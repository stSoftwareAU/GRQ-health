# Producer return (producer-return-v1)

Generated: 2026-12-20T01:08:42.000Z | GRQ version: 1.2.201 | Window: 28 days | Half-life: 7 days

Coverage: 14726 rows, 2026-11-27T16:56:36.000Z → 2026-12-19T23:59:18.000Z, 22.3 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 6.45 | 0.52787 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-19T23:59:18.000Z | 2598 | 0.05 | 0.995239 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 9 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 58 |
| Ockham | 1 | 10 | 6 |
| team-lamarck | 0 | 0 | 0 |
| team-backprop | 0 | 0 | 0 |
| team-forests | 0 | 0 | 0 |
| team-ockham | 0 | 0 | 0 |
| actualsValidation | 1 | 10 | 10 |
| validation | 1 | 10 | 10 |
| ATO | 1 | 10 | 10 |
| quality | 1 | 10 | 10 |
| snapshot | 1 | 10 | 10 |
| fxDaily | 1 | 10 | 10 |

### rocket

Derived: derived from decayed return: 2 competing producers share 70 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 35 |
| sampler | 5 | 50 | 35 |

### sloth

Derived: derived from decayed return: 8 competing producers share 160 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| sampler | 5 | 50 | 6 |
| discovery | 1 | 10 | 6 |
| team | 1 | 10 | 10 |
| team-ID | 1 | 10 | 10 |
| team-discovery | 1 | 10 | 10 |
| team-terminal | 1 | 10 | 10 |
| team-lamarck | 1 | 10 | 10 |
| team-backprop | 1 | 10 | 10 |
| team-forests | 1 | 10 | 10 |
| team-ockham | 1 | 10 | 10 |
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 12 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 102 |
| Ockham | 1 | 10 | 14 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 6 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 22.062627314814815 days of ledger coverage, 17 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 22.220613425925926 days of ledger coverage, 17 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 22.273078703703703 days of ledger coverage, 17 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 9 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 9 | 0 | 4218.71 | 0 |

Follow share in the after-window: 1365 of 1504 producer runs (90.8%)

## elephant

Coverage: 1507 rows, 2026-11-27T17:45:00.000Z → 2026-12-19T19:15:11.000Z, 22.1 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 120 | 0 | 0 | 71.95 | 0 | 0 | 0 | 84 | 0 | 0 | 0 | dry-run 117, unset 3 | 36 | 0 |
| Forests | 300 | 1 | 1 | 262.82 | 98 | 0 | 0 | 198 | 0.00249696 | 0.0000165858 | 0.0000110424 | dry-run 288, unset 12 | 2 | 4 |
| IntelligentDesign | 98 | 0 | 0 | 226.47 | 59 | 0 | 0 | 0 | 0.000240849 | 3.89265e-7 | 9.15625e-7 | dry-run 93, unset 5 | 39 | 46 |
| Lamarck | 194 | 0 | 0 | 164.94 | 19 | 0 | 0 | 173 | 0.000110766 | 9.826e-7 | 7.38883e-7 | dry-run 183, unset 11 | 2 | 1 |
| Ockham | 83 | 0 | 0 | 66.69 | 9 | 0 | 0 | 73 | 0.000019021 | 6.07672e-8 | 2.43851e-7 | dry-run 78, unset 5 | 1 | 1 |
| discovery | 99 | 0 | 0 | 83.18 | 0 | 0 | 32 | 0 | 0 | 0 | 0 | dry-run 89, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 98 | 98 | 0 | 11.70 |  |
| actualsValidation | 96 | 49 | 0 | 6.63 |  |
| fxDaily | 109 | 0 | 0 | 5.42 |  |
| quality | 100 | 13 | 1 | 85.82 | none 23 |
| snapshot | 104 | 0 | 0 | 24.55 | none 63, skipped 41 |
| validation | 106 | 0 | 1 | 550.66 |  |

## other

Coverage: 2450 rows, 2026-11-27T16:56:36.000Z → 2026-12-19T23:59:18.000Z, 22.3 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 61 | 0 | 0 | 92.97 | 17 | 0 | 0 | 0 | 0.000013837 | 0 | 1.30751e-7 | unset 61 | 44 | 12 |
| learn | 404 | 0 | 1 | 499.17 | 40 | 0 | 0 | 354 | 0 | 0 | 0 | unset 404 | 9 | 40 |
| sampler | 420 | 94 | 1 | 975.81 | 365 | 0 | 0 | 9 | 0 | 0 | 0 | unset 420 | 37 | 365 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 6 | 1 | 0 | 500.61 |  |
| easy | 675 | 9 | 0 | 1008.32 |  |
| industry | 69 | 0 | 0 | 43.51 |  |
| location | 52 | 0 | 0 | 33.64 |  |
| scorer | 700 | 585 | 1 | 517.99 |  |
| worldUncertaintyIndex | 63 | 0 | 0 | 0.28 |  |

## rocket

Coverage: 4013 rows, 2026-11-27T17:02:08.000Z → 2026-12-19T22:19:49.000Z, 22.2 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 988 | 0 | 1 | 1442.72 | 30 | 0 | 0 | 932 | 0 | 0 | 0 | dry-run 933, fallback-no-table 1, unset 54 | 24 | 30 |
| sampler | 2577 | 102 | 7 | 3293.63 | 2449 | 0 | 0 | 31 | 0 | 0 | 0 | dry-run 2390, fallback-no-table 2, unset 185 | 87 | 2449 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 448 | 3 | 1 | 524.21 | none 2, samples 429 |

## sloth

Coverage: 6756 rows, 2026-11-27T17:03:58.000Z → 2026-12-19T23:37:12.000Z, 22.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 180 | 0 | 0 | 98.54 | 0 | 0 | 0 | 146 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 55, unset 10 | 34 | 0 |
| Forests | 1464 | 0 | 0 | 1279.93 | 524 | 0 | 0 | 934 | 0.013132 | 0.0000134879 | 0.0000112157 | dry-run 58, fallback-ineligible 467, follow 870, unset 69 | 6 | 27 |
| IntelligentDesign | 205 | 0 | 1 | 443.51 | 72 | 0 | 0 | 0 | 0.0000742467 | 2.19611e-7 | 1.78455e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 69, unset 10 | 132 | 44 |
| Lamarck | 370 | 0 | 0 | 322.65 | 25 | 0 | 0 | 338 | 0.000225586 | 5.11245e-7 | 6.66006e-7 | dry-run 34, fallback-ineligible 190, follow 117, unset 29 | 7 | 0 |
| Ockham | 286 | 0 | 1 | 238.52 | 78 | 0 | 0 | 206 | 0.000253663 | 7.35395e-7 | 9.83163e-7 | dry-run 14, fallback-ineligible 106, follow 151, unset 15 | 1 | 4 |
| discovery | 204 | 0 | 0 | 173.23 | 0 | 0 | 64 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 64, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 733 | 18 | 4 | 997.47 | 669 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 38, unset 70 | 34 | 669 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 236 | 0 | 0 | 46.82 |  |
| exchange | 204 | 0 | 1 | 63.85 |  |
| fx | 214 | 0 | 0 | 75.06 |  |
| industry | 215 | 0 | 0 | 136.93 |  |
| location | 242 | 1 | 1 | 156.85 |  |
| team | 656 | 2 | 2 | 765.48 | none 9, samples 618 |
| team-ID | 207 | 0 | 0 | 144.63 |  |
| team-backprop | 210 | 0 | 0 | 35.46 |  |
| team-discovery | 211 | 0 | 0 | 83.05 | none 102 |
| team-forests | 218 | 0 | 0 | 0.90 |  |
| team-lamarck | 201 | 4 | 0 | 156.92 |  |
| team-ockham | 197 | 0 | 0 | 0.81 |  |
| team-terminal | 223 | 0 | 0 | 13.98 | samples 185 |
