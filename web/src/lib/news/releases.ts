import { m } from '#lib/paraglide/messages.js';

/**
 * «Was ist neu»: per release 2–4 short lines, one change each and separated
 * by a newline, for the people who use Alvyo, newest first, in their language
 * (the release table in docs/plan.md is the developers' account). The
 * `release` skill adds the lines of a new version; the store skills send them
 * as the release notes.
 */
export const releases: { version: string; date: string; text: () => string }[] = [
	{ version: '1.28.1', date: '2027-01-02', text: m.news_1_28_1 },
	{ version: '1.28.0', date: '2026-12-30', text: m.news_1_28_0 },
	{ version: '1.27.0', date: '2026-12-23', text: m.news_1_27_0 },
	{ version: '1.26.0', date: '2026-12-09', text: m.news_1_26_0 },
	{ version: '1.25.0', date: '2026-11-23', text: m.news_1_25_0 },
	{ version: '1.24.1', date: '2026-11-23', text: m.news_1_24_1 },
	{ version: '1.24.0', date: '2026-11-15', text: m.news_1_24_0 },
	{ version: '1.23.0', date: '2026-11-12', text: m.news_1_23_0 },
	{ version: '1.22.0', date: '2026-11-09', text: m.news_1_22_0 },
	{ version: '1.21.0', date: '2026-11-06', text: m.news_1_21_0 },
	{ version: '1.20.0', date: '2026-11-04', text: m.news_1_20_0 },
	{ version: '1.19.0', date: '2026-11-02', text: m.news_1_19_0 },
	{ version: '1.18.0', date: '2026-11-01', text: m.news_1_18_0 },
	{ version: '1.16.0', date: '2026-10-30', text: m.news_1_16_0 },
	{ version: '1.15.0', date: '2026-10-29', text: m.news_1_15_0 },
	{ version: '1.14.0', date: '2026-10-28', text: m.news_1_14_0 },
	{ version: '1.13.0', date: '2026-10-27', text: m.news_1_13_0 },
	{ version: '1.12.0', date: '2026-10-25', text: m.news_1_12_0 },
	{ version: '1.11.0', date: '2026-10-25', text: m.news_1_11_0 },
	{ version: '1.10.0', date: '2026-10-21', text: m.news_1_10_0 },
	{ version: '1.9.0', date: '2026-10-20', text: m.news_1_9_0 },
	{ version: '1.8.0', date: '2026-10-19', text: m.news_1_8_0 },
	{ version: '1.7.1', date: '2026-10-19', text: m.news_1_7_1 },
	{ version: '1.7.0', date: '2026-10-19', text: m.news_1_7_0 },
	{ version: '1.6.0', date: '2026-10-19', text: m.news_1_6_0 },
	{ version: '1.5.0', date: '2026-10-18', text: m.news_1_5_0 },
	{ version: '1.4.0', date: '2026-10-18', text: m.news_1_4_0 },
	{ version: '1.3.0', date: '2026-10-18', text: m.news_1_3_0 },
	{ version: '1.2.0', date: '2026-10-16', text: m.news_1_2_0 },
	{ version: '1.1.0', date: '2026-10-15', text: m.news_1_1_0 },
	{ version: '1.0.0', date: '2026-10-15', text: m.news_1_0_0 },
	{ version: '0.34.0', date: '2026-10-14', text: m.news_0_34_0 },
	{ version: '0.33.0', date: '2026-10-10', text: m.news_0_33_0 },
	{ version: '0.32.0', date: '2026-10-10', text: m.news_0_32_0 },
	{ version: '0.31.0', date: '2026-10-09', text: m.news_0_31_0 },
	{ version: '0.30.0', date: '2026-10-08', text: m.news_0_30_0 },
	{ version: '0.29.1', date: '2026-10-07', text: m.news_0_29_1 },
	{ version: '0.29.0', date: '2026-10-07', text: m.news_0_29_0 },
	{ version: '0.28.0', date: '2026-10-07', text: m.news_0_28_0 },
	{ version: '0.27.0', date: '2026-10-07', text: m.news_0_27_0 }
];
