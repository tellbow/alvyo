<script lang="ts">
	import Heart from '@lucide/svelte/icons/heart';
	import ConfirmDialog from '#lib/components/ConfirmDialog.svelte';
	import Avatar from '#lib/components/Avatar.svelte';
	import { primaryButtonSmall } from '#lib/components/actions.js';
	import { onMount } from 'svelte';
	import Pencil from '@lucide/svelte/icons/pencil';
	import Reply from '@lucide/svelte/icons/reply';
	import Trash2 from '@lucide/svelte/icons/trash-2';
	import { resolve } from '$app/paths';
	import { page } from '$app/state';
	import { api, type Me } from '#lib/api/client.js';
	import { m } from '#lib/paraglide/messages.js';
	import { intlLocale } from '#lib/util/locale.js';
	import { Hydrated } from '#lib/util/hydrated.svelte.js';
	import type { Community, SocialBody } from './community.svelte';
	import ReportButton from './ReportButton.svelte';
	import { formProof } from '#lib/spam/proof.js';
	import Trap from '#lib/spam/Trap.svelte';

	type Comment = SocialBody['comments'][number];

	let { community, user }: { community: Community; user: Me | null } = $props();

	const hydrated = new Hydrated();
	const social = $derived(community.social);
	const busy = $derived(community.busy);
	const error = $derived(community.error);
	// svelte-ignore state_referenced_locally
	const { kind, id, token } = community;
	let text = $state('');
	const proof = formProof();
	const prepare = () => void proof.start();
	// The comment being replied to or edited, and the text typed for it.
	let replyTo = $state<string>();
	let editing = $state<string>();
	let deleting = $state<string>(); // the comment asked about before deleting
	const commentAction =
		'inline-flex items-center gap-1 rounded-md px-1.5 py-1 hover:bg-stone-200 pointer-coarse:py-2';
	let draft = $state('');

	/** Comments with their replies below them; replies whose comment is not shown are left out. */
	const threads = $derived.by(() => {
		const all = social?.comments ?? [];
		return all
			.filter((c) => !c.parent_id)
			.map((c) => ({ comment: c, replies: all.filter((r) => r.parent_id === c.id) }));
	});

	const when = $derived(
		new Intl.DateTimeFormat(intlLocale(), {
			dateStyle: 'medium',
			timeStyle: 'short',
			timeZone: 'Europe/Zurich'
		})
	);

	const at = <S extends string>(suffix: S) => community.at(suffix);
	const params = () => community.params();
	const run = (call: Parameters<Community['run']>[0]) => community.run(call);

	async function post(e: SubmitEvent) {
		e.preventDefault();
		const body = { body: text.trim() };
		const sending = proof
			.take(e)
			.then((p) => api().POST(at('/comments'), { params: params(), body: { ...body, ...p } }));
		if (await run(sending)) text = '';
	}

	/** Opens the reply field of a thread (replies are one level deep). */
	function startReply(thread: string) {
		replyTo = thread;
		editing = undefined;
		draft = '';
	}

	function startEdit(c: Comment) {
		editing = c.id;
		replyTo = undefined;
		draft = c.body;
	}

	async function reply(e: SubmitEvent, parent: string) {
		e.preventDefault();
		const body = { body: draft.trim(), parent_id: parent };
		const sending = proof
			.take(e)
			.then((p) => api().POST(at('/comments'), { params: params(), body: { ...body, ...p } }));
		if (await run(sending)) replyTo = undefined;
	}

	async function saveEdit(e: SubmitEvent, comment: string) {
		e.preventDefault();
		const ok = await run(
			api().PATCH(at('/comments/{comment}'), {
				params: { path: { id, comment }, query: token ? { t: token } : {} },
				body: { body: draft.trim() }
			})
		);
		if (ok) editing = undefined;
	}

	function remove(comment: string) {
		return run(
			api().DELETE(at('/comments/{comment}'), {
				params: { path: { id, comment }, query: token ? { t: token } : {} }
			})
		);
	}

	onMount(() => void community.load());
</script>

{#snippet item(c: Comment, thread: string)}
	<div class="rounded-md bg-stone-50 px-2 py-1.5" data-testid="comment">
		<p class="flex flex-wrap items-center gap-x-1 text-xs text-stone-500">
			<Avatar id={c.author_avatar} class="size-5" />
			<span class="font-medium text-stone-700">{c.author_name}</span>
			@{c.author_username} · {when.format(new Date(c.created_at))}
			{#if c.edited_at}· {m.community_edited()}{/if}
		</p>
		{#if editing === c.id}
			<form method="post" onsubmit={(e) => saveEdit(e, c.id)} class="mt-1 flex flex-col gap-1.5">
				<textarea
					bind:value={draft}
					required
					maxlength="2000"
					rows="3"
					aria-label={m.community_edit()}
					class="rounded-md border border-stone-400 px-2 py-1"></textarea>
				<div class="flex gap-2">
					<button disabled={busy || !draft.trim()} class={primaryButtonSmall}>{m.save()}</button>
					<button type="button" class="underline" onclick={() => (editing = undefined)}
						>{m.report_cancel()}</button
					>
				</div>
			</form>
		{:else}
			<p class="whitespace-pre-line">{c.body}</p>
		{/if}
		<!-- Real buttons, deleting asked again (feedback issue 45). -->
		<div class="mt-1 flex flex-wrap items-center gap-1 text-xs text-stone-600">
			{#if social?.can_comment && editing !== c.id}
				<button type="button" class={commentAction} onclick={() => startReply(thread)}
					><Reply class="size-3.5" aria-hidden="true" />{m.community_reply()}</button
				>
			{/if}
			{#if c.can_edit && social?.comments_enabled && editing !== c.id}
				<button type="button" class={commentAction} onclick={() => startEdit(c)}
					><Pencil class="size-3.5" aria-hidden="true" />{m.community_edit()}</button
				>
			{/if}
			{#if c.can_delete}
				<button
					type="button"
					class="{commentAction} text-red-700 dark:text-red-400"
					onclick={() => (deleting = c.id)}
					><Trash2 class="size-3.5" aria-hidden="true" />{m.community_comment_delete()}</button
				>
				<ConfirmDialog
					bind:open={() => deleting === c.id, (v) => (deleting = v ? c.id : undefined)}
					question={m.route_delete_confirm()}
					action={m.community_comment_delete()}
					onconfirm={() => remove(c.id)}
				/>
			{/if}
			{#if user && c.author_username !== user.username}
				<ReportButton target={{ kind: 'comment', id: c.id }} />
			{/if}
		</div>
	</div>
{/snippet}

<section class="flex flex-col gap-3 border-t border-stone-200 pt-3 text-sm" data-testid="social">
	{#if social}
		<div class="flex flex-wrap items-center gap-3">
			<button
				type="button"
				class={[
					'rounded-full px-2.5 py-0.5 ring-1 ring-stone-300 enabled:hover:bg-rose-50 disabled:opacity-60 dark:enabled:hover:bg-rose-950/40',
					social.liked && 'text-rose-700 dark:text-rose-400'
				]}
				aria-pressed={social.liked}
				disabled={!user || busy}
				title={user ? undefined : m.community_login_to_like()}
				onclick={() => community.like()}
				data-testid="like"
			>
				<Heart
					class="inline size-3.5 align-[-0.15em] {social.liked ? 'fill-current' : ''}"
					aria-hidden="true"
				/>
				{m.community_likes({ n: social.likes })}
			</button>
			<span class="text-stone-600">{m.community_comments({ n: social.comments.length })}</span>
			{#if social.can_moderate}
				<label class="ml-auto flex items-center gap-1 text-xs text-stone-600">
					<input
						type="checkbox"
						checked={social.comments_enabled}
						onchange={(e) => community.toggle(e.currentTarget.checked)}
					/>
					{m.community_comments_allowed()}
				</label>
			{/if}
		</div>

		{#if !social.comments_enabled}
			<p class="text-xs text-stone-500">{m.community_comments_off()}</p>
		{/if}

		{#if threads.length > 0}
			<ol class="flex flex-col gap-2" data-testid="comments">
				{#each threads as { comment: c, replies } (c.id)}
					<li class="flex flex-col gap-1">
						{@render item(c, c.id)}
						{#if replies.length > 0}
							<ol
								class="ml-4 flex flex-col gap-1 border-l-2 border-stone-200 pl-2"
								data-testid="replies"
							>
								{#each replies as r (r.id)}
									<li>{@render item(r, c.id)}</li>
								{/each}
							</ol>
						{/if}
						{#if replyTo === c.id}
							<form
								method="post"
								onsubmit={(e) => reply(e, c.id)}
								class="ml-4 flex flex-col gap-1.5 pl-2"
							>
								<Trap />
								<textarea
									bind:value={draft}
									onfocus={prepare}
									required
									maxlength="2000"
									rows="2"
									placeholder={m.community_reply_placeholder()}
									aria-label={m.community_reply_placeholder()}
									class="rounded-md border border-stone-400 px-2 py-1"></textarea>
								<div class="flex gap-2">
									<button disabled={busy || !draft.trim()} class={primaryButtonSmall}
										>{m.community_reply()}</button
									>
									<button type="button" class="underline" onclick={() => (replyTo = undefined)}
										>{m.report_cancel()}</button
									>
								</div>
							</form>
						{/if}
					</li>
				{/each}
			</ol>
		{/if}

		{#if social.can_comment}
			<form method="post" onsubmit={post} class="flex flex-col gap-1.5">
				<Trap />
				<textarea
					bind:value={text}
					onfocus={prepare}
					required
					maxlength="2000"
					rows="3"
					placeholder={m.community_comment_placeholder()}
					aria-label={m.community_comment_placeholder()}
					class="rounded-md border border-stone-400 px-2 py-1"></textarea>
				<button
					disabled={!hydrated.value || busy || !text.trim()}
					class="{primaryButtonSmall} self-start">{m.community_comment_send()}</button
				>
			</form>
		{:else if !user && social.comments_enabled}
			<p class="text-xs text-stone-500">
				<!-- resolve() gives the path; only the query is added -->
				<!-- eslint-disable svelte/no-navigation-without-resolve -->
				<a
					href={`${resolve('/login')}?redirect=${encodeURIComponent(page.url.pathname + page.url.search)}`}
					class="underline">{m.community_login_to_comment()}</a
				>
				<!-- eslint-enable svelte/no-navigation-without-resolve -->
			</p>
		{:else if user && !user.email_verified && social.comments_enabled}
			<p class="text-xs text-stone-500">{m.community_verify_to_comment()}</p>
		{/if}

		{#if error}<p role="alert" class="text-xs text-red-700 dark:text-red-400">{error}</p>{/if}

		{#if user && !social.can_moderate}
			<div>
				<ReportButton target={{ kind: kind === 'routes' ? 'route' : 'journey', id, token }} />
			</div>
		{/if}
	{/if}
</section>
