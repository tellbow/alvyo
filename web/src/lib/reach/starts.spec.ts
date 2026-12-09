import { describe, expect, it } from 'vitest';
import type { ReachStart } from '#lib/api/client.js';
import { band, filterStarts } from './starts';

const start = (name: string, hours: number, grade: number, kind: ReachStart['kind']) =>
	({
		name,
		kind,
		detail: '',
		at: [7.7, 46.1],
		duration_s: hours * 3600,
		sac_grade: grade
	}) as ReachStart;

describe('starts', () => {
	const starts = [
		start('Hütte', 1.5, 4, 'hut'),
		start('Bus', 3, 2, 'pt_stop'),
		start('Zug', 6, 3, 'pt_stop')
	];

	it('bands by the areas’ hours', () => {
		expect(starts.map(band)).toEqual([2, 4, 8]);
		expect(band(start('Rand', 2, 1, 'hut'))).toBe(2);
	});

	it('filters by time, grade and kind', () => {
		const names = (f: Parameters<typeof filterStarts>[1]) =>
			filterStarts(starts, f).map((s) => s.name);
		expect(names({ hours: 8, grade: 6, kind: 'all' })).toEqual(['Hütte', 'Bus', 'Zug']);
		expect(names({ hours: 4, grade: 6, kind: 'all' })).toEqual(['Hütte', 'Bus']);
		expect(names({ hours: 8, grade: 3, kind: 'all' })).toEqual(['Bus', 'Zug']);
		expect(names({ hours: 8, grade: 6, kind: 'pt_stop' })).toEqual(['Bus', 'Zug']);
	});
});
