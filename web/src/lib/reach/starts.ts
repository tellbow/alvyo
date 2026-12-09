import type { ReachStart } from '#lib/api/client.js';

/** What the starting points are narrowed to: at most hours, up to grade, of a kind. */
export type StartFilter = { hours: number; grade: number; kind: 'all' | ReachStart['kind'] };

/** The time band of a start (2, 4 or 8 h), as the areas' colours. */
export function band(s: ReachStart): number {
	return s.duration_s <= 2 * 3600 ? 2 : s.duration_s <= 4 * 3600 ? 4 : 8;
}

/** The starts the filter lets through, in their order (the quickest first). */
export function filterStarts(starts: ReachStart[], f: StartFilter): ReachStart[] {
	return starts.filter(
		(s) =>
			s.duration_s <= f.hours * 3600 &&
			s.sac_grade <= f.grade &&
			(f.kind === 'all' || s.kind === f.kind)
	);
}
