<script lang="ts">
	import { fromAction } from 'svelte/attachments';
	import { NativeSelect } from '#lib/components/ui/native-select/index.js';
	import { intlLocale } from '#lib/util/locale.js';
	import { page } from '$app/state';
	import { choose } from '#lib/util/choose.js';
	import type { GeoJSONSource, Map as MapLibreMap, MapMouseEvent } from 'maplibre-gl';
	import type * as MapLibre from 'maplibre-gl';
	import { resolve } from '$app/paths';
	import { api, type FoundPlace, type Me, type ReachStart } from '#lib/api/client.js';
	import LayerSwitcher from '#lib/map/LayerSwitcher.svelte';
	import Map from '#lib/map/Map.svelte';
	import {
		OSM_ATTRIBUTION,
		ROUTE_PREFIX,
		TERRAIN_TILES_ATTRIBUTION,
		type BaseMapId,
		type OverlayId
	} from '#lib/map/styles.js';
	import { m } from '#lib/paraglide/messages.js';
	import PlaceSearch from '#lib/planner/PlaceSearch.svelte';
	import PlanTabs from '#lib/planner/PlanTabs.svelte';
	import { planQuery } from '#lib/planner/query.js';
	import { formatDuration, type Profile } from '#lib/planner/route.js';
	import Seo from '#lib/seo/Seo.svelte';
	import { band, filterStarts, type StartFilter } from './starts';

	// «Wie weit komme ich?»: from a point on the map or a place, the areas
	// reached on foot within 2, 4 and 8 hours at the user's pace. «Hierher»
	// turns it round: from where the point (a summit) is reached, and the
	// stops and huts to start from.
	let { user }: { user: Me | null } = $props();

	const COLORS: Record<number, string> = { 2: '#16a34a', 4: '#eab308', 8: '#dc2626' };
	const AREAS = ROUTE_PREFIX + 'reach';
	const START = ROUTE_PREFIX + 'reach-start';
	const STARTS = ROUTE_PREFIX + 'reach-starts';
	// The list shows the quickest; the map all that pass the filter.
	const LISTED = 30;

	type Area = { hours: number; outline: number[][][] };

	let base = $state<BaseMapId>('landeskarte');
	let overlays = $state<OverlayId[]>(['wanderwege']);
	let map = $state<MapLibreMap>();
	let profile = $state<Profile>('hike');
	let towards = $state(false);
	// The point asked about: the start, or with «Hierher» the destination.
	let start = $state<{ at: [number, number]; name: string }>();
	let areas = $state<Area[]>([]);
	let starts = $state<ReachStart[]>([]);
	let filter = $state<StartFilter>({ hours: 8, grade: 6, kind: 'all' });
	const shown = $derived(filterStarts(starts, filter));
	let status = $state<'idle' | 'busy' | 'done' | 'error'>('idle');
	let error = $state('');
	let asked = 0;

	async function reach() {
		if (!start) return;
		const mine = ++asked;
		status = 'busy';
		const { data, response } = await api().POST('/routing/reach', {
			body: { from: { lon: start.at[0], lat: start.at[1] }, profile, to: towards }
		});
		if (mine !== asked) return;
		if (data) {
			areas = data.areas;
			starts = data.starts ?? [];
			status = 'done';
			return;
		}
		areas = [];
		starts = [];
		status = 'error';
		error =
			response.status === 422
				? m.reach_error_422()
				: response.status === 429
					? m.leg_error_429()
					: m.reach_error_other();
	}

	function startAt(at: [number, number], name = '') {
		popup?.remove();
		start = { at, name };
		void reach();
	}

	function pick(place: FoundPlace) {
		startAt([place.at[0], place.at[1]], place.name);
		map?.easeTo({ center: [place.at[0], place.at[1]], zoom: Math.min(map.getZoom(), 10) });
	}

	function center(): [number, number] | undefined {
		const c = map?.getCenter();
		return c ? [c.lng, c.lat] : undefined;
	}

	let popup: MapLibre.Popup | undefined;

	/** The planner from a starting point to the destination («Hierher»). */
	function planFrom(s: { at: [number, number]; name: string }): string {
		return `${resolve('/plan')}?${planQuery(s, start!.at, profile)}`;
	}

	const kindLabel = (kind: ReachStart['kind']) =>
		kind === 'hut' ? m.place_kind_hut() : m.place_kind_pt_stop();

	/** «Hütte · ≈ 2 h 10 min · T4» */
	function startDetail(s: ReachStart): string {
		const grade = s.sac_grade > 0 ? ` · T${s.sac_grade}` : '';
		return `${kindLabel(s.kind)} · ≈ ${formatDuration(s.duration_s)}${grade}`;
	}

	const el = (tag: string, cls: string, text = '') => {
		const e = document.createElement(tag);
		e.className = cls;
		e.textContent = text;
		return e;
	};

	/**
	 * A click inside the areas: plan a route there from the start, with the
	 * same profile, or start from there instead; with «Hierher» from there to
	 * the destination.
	 */
	function offerPlan(lib: typeof MapLibre, mp: MapLibreMap, at: [number, number], hours: number) {
		if (!start) return;
		// MapLibre's popups stay white in dark mode: fixed light-mode colours.
		const box = el('div', 'flex flex-col items-start gap-2 text-sm text-[#14201a]');
		box.dataset.testid = 'reach-popup';
		box.append(el('p', 'text-[#56645c]', m.reach_within({ hours })));
		const plan = el(
			'a',
			'rounded-md bg-[#f28a48] px-2 py-1 font-medium text-on-accent',
			towards ? m.reach_plan_from() : m.reach_plan_here()
		) as HTMLAnchorElement;
		plan.href = towards
			? planFrom({ at, name: '' })
			: `${resolve('/plan')}?${planQuery(start, at, profile)}`;
		const again = el(
			'button',
			'text-[#b4531d] underline',
			towards ? m.reach_target_here() : m.reach_start_here()
		);
		(again as HTMLButtonElement).type = 'button';
		again.onclick = () => startAt(at);
		box.append(plan, again);
		popup?.remove();
		popup = new lib.Popup({ maxWidth: '260px' }).setLngLat(at).setDOMContent(box).addTo(mp);
	}

	/** A starting point's popup: what it is, how long and how hard, and planning from it. */
	function offerStart(lib: typeof MapLibre, mp: MapLibreMap, s: ReachStart) {
		const box = el('div', 'flex flex-col items-start gap-2 text-sm text-[#14201a]');
		box.dataset.testid = 'reach-start-popup';
		box.append(el('p', 'font-medium', s.name), el('p', 'text-[#56645c]', startDetail(s)));
		const plan = el(
			'a',
			'rounded-md bg-[#f28a48] px-2 py-1 font-medium text-on-accent',
			m.reach_plan_from()
		) as HTMLAnchorElement;
		plan.href = planFrom({ at: [s.at[0], s.at[1]], name: s.name });
		box.append(plan);
		popup?.remove();
		popup = new lib.Popup({ maxWidth: '260px' })
			.setLngLat([s.at[0], s.at[1]])
			.setDOMContent(box)
			.addTo(mp);
	}

	function onready(mp: MapLibreMap, lib: typeof MapLibre) {
		// Areas from GraphHopper: OpenStreetMap's paths, slopes from Mapzen's terrain tiles.
		mp.addSource(AREAS, {
			type: 'geojson',
			data: { type: 'FeatureCollection', features: [] },
			attribution: `${OSM_ATTRIBUTION} ${TERRAIN_TILES_ATTRIBUTION}`
		});
		mp.addLayer({
			id: AREAS,
			type: 'fill',
			source: AREAS,
			paint: { 'fill-color': ['get', 'color'], 'fill-opacity': 0.35 }
		});
		// A white edge under the outline: the trails are yellow and red too.
		mp.addLayer({
			id: AREAS + '-edge',
			type: 'line',
			source: AREAS,
			paint: { 'line-color': '#ffffff', 'line-width': 5 }
		});
		mp.addLayer({
			id: AREAS + '-line',
			type: 'line',
			source: AREAS,
			paint: { 'line-color': ['get', 'color'], 'line-width': 2.5 }
		});
		mp.addSource(START, { type: 'geojson', data: { type: 'FeatureCollection', features: [] } });
		mp.addLayer({
			id: START,
			type: 'circle',
			source: START,
			paint: {
				'circle-radius': 7,
				'circle-color': '#14201a',
				'circle-stroke-color': '#ffffff',
				'circle-stroke-width': 2
			}
		});
		// The starting points, coloured by their time to the destination.
		mp.addSource(STARTS, { type: 'geojson', data: { type: 'FeatureCollection', features: [] } });
		mp.addLayer({
			id: STARTS,
			type: 'circle',
			source: STARTS,
			paint: {
				'circle-radius': 6,
				'circle-color': ['get', 'color'],
				'circle-stroke-color': '#14201a',
				'circle-stroke-width': 1.5
			}
		});
		mp.on('click', STARTS, (e) => {
			const i = Number(e.features?.[0]?.properties.i);
			if (!shown[i]) return;
			e.preventDefault();
			offerStart(lib, mp, shown[i]);
		});
		mp.on('mouseenter', STARTS, () => (mp.getCanvas().style.cursor = 'pointer'));
		mp.on('mouseleave', STARTS, () => (mp.getCanvas().style.cursor = ''));
		mp.on('click', (e: MapMouseEvent) => {
			// Clicks on a hut's or a stop's pin are their own.
			if (!user || e.defaultPrevented || e.originalEvent.target !== mp.getCanvas()) return;
			const at: [number, number] = [e.lngLat.lng, e.lngLat.lat];
			const inside = mp.queryRenderedFeatures(e.point, { layers: [AREAS] });
			if (inside.length === 0) return startAt(at);
			offerPlan(lib, mp, at, Math.min(...inside.map((f) => Number(f.properties.hours))));
		});
		map = mp;
	}

	// The areas, the largest underneath; the start on top.
	$effect(() => {
		if (!map) return;
		(map.getSource(AREAS) as GeoJSONSource | undefined)?.setData({
			type: 'FeatureCollection',
			features: [...areas]
				.sort((a, b) => b.hours - a.hours)
				.map((a) => ({
					type: 'Feature',
					geometry: { type: 'Polygon', coordinates: a.outline },
					properties: { hours: a.hours, color: COLORS[a.hours] ?? '#5d6a62' }
				}))
		});
		(map.getSource(STARTS) as GeoJSONSource | undefined)?.setData({
			type: 'FeatureCollection',
			features: (status === 'done' ? shown : []).map((s, i) => ({
				type: 'Feature',
				geometry: { type: 'Point', coordinates: [s.at[0], s.at[1]] },
				properties: { i, color: COLORS[band(s)] }
			}))
		});
		(map.getSource(START) as GeoJSONSource | undefined)?.setData({
			type: 'FeatureCollection',
			features: start
				? [{ type: 'Feature', geometry: { type: 'Point', coordinates: start.at }, properties: {} }]
				: []
		});
	});
	// Back here after logging in.
	const loginHref = $derived(
		`${resolve('/login')}?redirect=${encodeURIComponent(page.url.pathname + page.url.search)}`
	);
</script>

<Seo title={m.reach_title()} index={false} />

<main class="flex min-h-0 flex-1 flex-col md:flex-row">
	<section class="relative h-[50dvh] shrink-0 md:h-auto md:flex-1 md:shrink">
		<Map bind:base bind:overlays {onready} />
		<LayerSwitcher bind:base bind:overlays />
		{#if status === 'busy'}
			<p
				class="pointer-events-none absolute inset-x-0 top-14 z-10 mx-auto w-fit max-w-[calc(100%-2rem)] rounded-md bg-stone-900/85 px-3 py-2 text-sm text-stone-50 shadow"
				role="status"
			>
				{towards ? m.reach_busy_to() : m.reach_busy()}
			</p>
		{/if}
	</section>

	<aside
		class="flex min-h-0 flex-1 flex-col gap-4 overflow-y-auto border-t border-stone-200 bg-surface p-4 md:w-80 md:flex-none md:border-t-0 md:border-l"
		data-testid="reach-panel"
	>
		<PlanTabs current="reach" />
		<h1 class="text-xl font-semibold">{m.reach_title()}</h1>
		{#if !user}
			<p class="rounded-md bg-stone-100 p-3 text-sm">
				{m.reach_hint_login()}
				<!-- resolve() gives the path; only the query is added -->
				<!-- eslint-disable-next-line svelte/no-navigation-without-resolve -->
				<a href={loginHref} class="text-accent-ink underline">{m.nav_login()}</a>
			</p>
		{:else}
			<div
				class="flex rounded-md border border-stone-300 p-0.5 text-sm"
				data-testid="reach-direction"
			>
				{#each [false, true] as to (to)}
					<button
						type="button"
						class={[
							'flex-1 rounded px-2 py-1',
							towards === to ? 'bg-stone-900 text-stone-50' : 'text-stone-700'
						]}
						aria-pressed={towards === to}
						onclick={() => {
							if (towards === to) return;
							towards = to;
							void reach();
						}}>{to ? m.reach_dir_to() : m.reach_dir_from()}</button
					>
				{/each}
			</div>
			<p class="text-sm text-stone-600">{towards ? m.reach_intro_to() : m.reach_intro()}</p>
			<PlaceSearch
				label={towards ? m.reach_search_to() : m.reach_search()}
				near={center}
				onpick={pick}
			/>
			<label class="flex flex-col gap-1 text-sm">
				<span class="font-medium">{m.plan_profile()}</span>
				<NativeSelect
					bind:value={profile}
					{@attach fromAction(choose, () => () => void reach())}
					data-testid="reach-profile"
				>
					<option value="hike">{m.plan_profile_hike()}</option>
					<option value="alpine">{m.plan_profile_alpine()}</option>
				</NativeSelect>
			</label>
			{#if start}
				<p class="text-sm" data-testid="reach-start">
					<span class="font-medium">{towards ? m.reach_target() : m.reach_start()}:</span>
					{start.name || `${start.at[1].toFixed(4)}, ${start.at[0].toFixed(4)}`}
				</p>
			{/if}
			{#if status === 'error'}
				<p class="text-sm text-red-700 dark:text-red-400" role="alert">{error}</p>
			{:else if status === 'done'}
				<ul class="flex flex-col gap-1 text-sm" data-testid="reach-legend">
					{#each areas as a (a.hours)}
						<li class="flex items-center gap-2">
							<span
								class="inline-block size-3 rounded-sm"
								style:background-color={COLORS[a.hours]}
								aria-hidden="true"
							></span>
							{m.reach_within({ hours: a.hours })}
						</li>
					{/each}
				</ul>
				<p class="text-sm" data-testid="reach-plan-hint">
					{towards ? m.reach_plan_hint_to() : m.reach_plan_hint()}
				</p>
				{#if towards}
					<section class="flex flex-col gap-2" data-testid="reach-starts">
						<h2 class="font-semibold">{m.reach_starts()}</h2>
						<div class="grid grid-cols-3 gap-2 text-sm">
							<label class="flex flex-col gap-1">
								<span>{m.reach_starts_hours()}</span>
								<NativeSelect bind:value={filter.hours} data-testid="reach-starts-hours">
									{#each [2, 4, 8] as h (h)}
										<option value={h}>{h} h</option>
									{/each}
								</NativeSelect>
							</label>
							<label class="flex flex-col gap-1">
								<span>{m.reach_starts_grade()}</span>
								<NativeSelect bind:value={filter.grade} data-testid="reach-starts-grade">
									{#each [1, 2, 3, 4, 5, 6] as g (g)}
										<option value={g}>T{g}</option>
									{/each}
								</NativeSelect>
							</label>
							<label class="flex flex-col gap-1">
								<span>{m.place_kind()}</span>
								<NativeSelect bind:value={filter.kind} data-testid="reach-starts-kind">
									<option value="all">{m.place_kind_all()}</option>
									<option value="pt_stop">{m.place_kind_pt_stop()}</option>
									<option value="hut">{m.place_kind_hut()}</option>
								</NativeSelect>
							</label>
						</div>
						{#if shown.length === 0}
							<p class="text-sm text-stone-600">{m.reach_starts_none()}</p>
						{:else}
							<ul class="flex flex-col gap-1 text-sm">
								{#each shown.slice(0, LISTED) as s, i (i)}
									<li class="flex items-start gap-2">
										<span
											class="mt-1 inline-block size-3 shrink-0 rounded-full border border-stone-900"
											style:background-color={COLORS[band(s)]}
											aria-hidden="true"
										></span>
										<a
											href={planFrom({ at: [s.at[0], s.at[1]], name: s.name })}
											class="flex flex-col hover:underline"
											data-testid="reach-start-item"
										>
											<span class="font-medium">{s.name}</span>
											<span class="text-xs text-stone-600">{startDetail(s)}</span>
										</a>
									</li>
								{/each}
							</ul>
							{#if shown.length > LISTED}
								<p class="text-xs text-stone-500">
									{m.reach_starts_more({ count: shown.length - LISTED })}
								</p>
							{/if}
						{/if}
						<p class="text-xs text-stone-500">{m.reach_starts_note()}</p>
					</section>
				{/if}
				<p class="text-xs text-stone-500">{m.reach_note()}</p>
				{#if (user.speed_factor ?? 1) !== 1}
					<p class="text-xs text-stone-500">
						{m.reach_pace({ pace: (user.speed_factor ?? 1).toLocaleString(intlLocale()) })}
						<a href={resolve('/account')} class="text-accent-ink underline"
							>{m.reach_pace_change()}</a
						>
					</p>
				{/if}
			{/if}
		{/if}
	</aside>
</main>
