<script lang="ts">
	import Check from '@lucide/svelte/icons/check';
	import ConfirmDialog from '#lib/components/ConfirmDialog.svelte';
	import { api } from '#lib/api/client.js';
	import { actionButton, menuItem } from '#lib/components/actions.js';
	import MoreMenu from '#lib/components/MoreMenu.svelte';
	import { m } from '#lib/paraglide/messages.js';
	import { swissToday } from '#lib/travel/travel.js';
	import { doneDate } from './done';

	// «Gewandert»: the viewer marks a route or journey as hiked on a day, again
	// on a later hike, or takes their latest mark back; a recorded hike or
	// ticked-off stages (by) count without one.
	let {
		kind,
		id,
		token,
		doneOn,
		marked,
		by,
		testid = 'done',
		onchange
	}: {
		kind: 'routes' | 'journeys';
		id: string;
		token?: string;
		doneOn?: string;
		marked: boolean;
		by: 'hike' | 'stages';
		/** Several on a page (a collection's rows) need their own. */
		testid?: string;
		onchange?: (doneOn: string | undefined) => void;
	} = $props();

	const today = swissToday();
	// svelte-ignore state_referenced_locally
	let on = $state(doneOn);
	// svelte-ignore state_referenced_locally
	let isMarked = $state(marked);
	let day = $state(today);
	let failed = $state(false);

	async function call(mark: boolean) {
		const params = { path: { id }, query: token ? { t: token } : {} };
		const body = { done_on: day };
		// openapi-fetch needs literal paths, hence one branch per kind.
		return kind === 'routes'
			? mark
				? api().PUT('/routes/{id}/done', { params, body })
				: api().DELETE('/routes/{id}/done', { params })
			: mark
				? api().PUT('/journeys/{id}/done', { params, body })
				: api().DELETE('/journeys/{id}/done', { params });
	}

	let asking = $state(false);

	async function set(mark: boolean, close: () => void) {
		const { data } = await call(mark);
		failed = !data;
		if (!data) return;
		on = data.done_on;
		isMarked = data.done_marked;
		day = today;
		onchange?.(on);
		close();
	}
</script>

<MoreMenu
	{testid}
	left
	label={on ? doneDate(on) : m.done_button()}
	icon={Check}
	ariaLabel={on ? m.done_on({ date: doneDate(on) }) : m.done_button()}
	buttonClass="{actionButton} {on ? 'border-accent bg-accent-soft font-semibold' : ''}"
>
	{#snippet children(close)}
		<label class="flex items-center gap-2 px-2.5 py-2">
			{m.done_day()}
			<input
				type="date"
				max={today}
				bind:value={day}
				class="min-w-0 flex-1 rounded-md border border-stone-400 px-1.5 py-1"
				data-testid="{testid}-day"
			/>
		</label>
		<button
			type="button"
			class="{menuItem} items-center gap-2 font-medium"
			disabled={!day || day > today}
			onclick={() => set(true, close)}
			data-testid="{testid}-save"
			><Check class="size-4" aria-hidden="true" />{on ? m.done_again() : m.done_button()}</button
		>
		{#if on && isMarked}
			<button
				type="button"
				class="{menuItem} text-red-700 dark:text-red-400"
				onclick={() => {
					close();
					asking = true;
				}}
				data-testid="{testid}-remove">{m.done_remove()}</button
			>
		{:else if on}
			<p class="px-2.5 py-1 text-xs text-stone-500">
				{by === 'hike' ? m.done_by_hike() : m.done_by_stages()}
			</p>
		{/if}
		{#if failed}<p class="px-2.5 py-1 text-xs text-red-700 dark:text-red-400" role="alert">
				{m.error_generic()}
			</p>{/if}
	{/snippet}
</MoreMenu>
<ConfirmDialog
	bind:open={asking}
	question={on ? m.done_remove_confirm({ date: doneDate(on) }) : ''}
	action={m.done_remove()}
	onconfirm={() => set(false, () => {})}
	actionTestid="{testid}-remove-confirm"
/>
