# Producer return (producer-return-v1)

Generated: 2026-12-23T13:35:09.000Z | GRQ version: 1.2.237 | Window: 28 days | Half-life: 7 days

Coverage: 17390 rows, 2026-11-27T16:56:36.000Z → 2026-12-23T12:56:37.000Z, 25.8 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 9.97 | 0.372582 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-23T12:16:01.000Z | 4224 | 0.05 | 0.994573 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 5 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 58 |
| Ockham | 1 | 10 | 7 |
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

Derived: unknown return: learn published but no publish has a measured gain

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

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
| Forests | 4 | 40 | 100 |
| Ockham | 1 | 10 | 16 |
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

Follow: eligible: 25.49420138888889 days of ledger coverage, 20 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 25.743773148148147 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 25.828229166666667 days of ledger coverage, 20 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 12 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 13 | 0 | 5856.04 | 0 |

Follow share in the after-window: 1990 of 2129 producer runs (93.5%)

## elephant

Coverage: 1716 rows, 2026-11-27T17:45:00.000Z → 2026-12-23T05:36:39.000Z, 25.5 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 131 | 0 | 0 | 78.24 | 0 | 0 | 0 | 0 | 92 | 0 | 0 | 0 | dry-run 128, unset 3 | 39 | 0 |
| Forests | 345 | 1 | 1 | 301.70 | 118 | 113 | 0 | 0 | 223 | 0.00265181 | 0.0000125189 | 0.0000102899 | dry-run 333, unset 12 | 2 | 5 |
| IntelligentDesign | 110 | 0 | 1 | 255.17 | 62 | 14 | 0 | 0 | 0 | 0.000242288 | 2.92467e-7 | 6.90921e-7 | dry-run 105, unset 5 | 47 | 48 |
| Lamarck | 218 | 0 | 0 | 184.72 | 20 | 19 | 0 | 0 | 196 | 0.000112575 | 7.35303e-7 | 6.58745e-7 | dry-run 207, unset 11 | 2 | 1 |
| Ockham | 98 | 0 | 1 | 78.72 | 14 | 13 | 0 | 0 | 82 | 0.0000361716 | 6.26054e-7 | 5.23378e-7 | dry-run 93, unset 5 | 1 | 1 |
| discovery | 118 | 0 | 0 | 91.13 | 2 | 1 | 0 | 49 | 0 | 7.48925e-7 | 5.45897e-8 | 2.63317e-8 | dry-run 108, unset 10 | 67 | 1 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 110 | 99 | 0 | 14.06 |  |
| actualsValidation | 107 | 49 | 0 | 8.37 |  |
| fxDaily | 119 | 0 | 0 | 6.15 |  |
| quality | 111 | 17 | 1 | 103.10 | none 26 |
| snapshot | 122 | 0 | 0 | 29.69 | none 63, skipped 59 |
| validation | 127 | 0 | 2 | 665.53 |  |

## other

Coverage: 3028 rows, 2026-11-27T16:56:36.000Z → 2026-12-23T09:25:15.000Z, 25.7 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 72 | 1 | 0 | 106.55 | 18 | 5 | 0 | 0 | 0 | 0.000013837 | 0 | 9.01769e-8 | unset 72 | 53 | 13 |
| learn | 458 | 0 | 1 | 571.81 | 44 | 0 | 0 | 0 | 404 | 0 | 0 | 0 | unset 458 | 9 | 44 |
| sampler | 650 | 277 | 1 | 1100.35 | 408 | 19 | 0 | 0 | 11 | 4.85724e-9 | 1.25946e-11 | 7.44754e-12 | unset 650 | 41 | 389 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 8 | 2 | 0 | 590.10 |  |
| easy | 789 | 9 | 0 | 1170.78 |  |
| industry | 82 | 8 | 0 | 46.64 |  |
| location | 68 | 13 | 0 | 35.66 |  |
| scorer | 822 | 614 | 2 | 598.99 |  |
| worldUncertaintyIndex | 79 | 0 | 0 | 0.35 |  |

## rocket

Coverage: 4679 rows, 2026-11-27T17:02:08.000Z → 2026-12-23T10:53:10.000Z, 25.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1176 | 0 | 4 | 1707.44 | 33 | 0 | 0 | 0 | 1113 | 0 | 0 | 0 | dry-run 1121, fallback-no-table 1, unset 54 | 25 | 33 |
| sampler | 2985 | 102 | 12 | 3793.30 | 2848 | 101 | 0 | 0 | 35 | 0.0000101539 | 7.14179e-9 | 4.39849e-9 | dry-run 2798, fallback-no-table 2, unset 185 | 87 | 2747 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 518 | 3 | 1 | 606.35 | none 2, samples 499 |

## sloth

Coverage: 7967 rows, 2026-11-27T17:03:58.000Z → 2026-12-23T12:56:37.000Z, 25.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 203 | 0 | 0 | 110.33 | 0 | 0 | 0 | 0 | 167 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 78, unset 10 | 36 | 0 |
| Forests | 1874 | 0 | 5 | 1622.30 | 704 | 669 | 0 | 0 | 1159 | 0.0145136 | 0.0000100827 | 0.00000950982 | dry-run 58, fallback-ineligible 467, follow 1280, unset 69 | 6 | 35 |
| IntelligentDesign | 231 | 0 | 1 | 501.71 | 79 | 34 | 0 | 0 | 0 | 0.0000907564 | 2.39771e-7 | 2.03722e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 95, unset 10 | 151 | 45 |
| Lamarck | 407 | 0 | 0 | 353.35 | 26 | 26 | 0 | 0 | 374 | 0.000229436 | 4.02354e-7 | 5.65481e-7 | dry-run 34, fallback-ineligible 190, follow 154, unset 29 | 7 | 0 |
| Ockham | 359 | 0 | 2 | 300.66 | 109 | 104 | 0 | 0 | 247 | 0.000339008 | 9.98183e-7 | 0.00000107029 | dry-run 14, fallback-ineligible 106, follow 224, unset 15 | 1 | 5 |
| discovery | 231 | 0 | 0 | 180.56 | 1 | 1 | 0 | 90 | 0 | 3.40117e-7 | 1.96739e-8 | 6.85517e-9 | dry-run 12, fallback-ineligible 113, follow 91, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 762 | 18 | 4 | 1033.50 | 698 | 7 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 67, unset 70 | 34 | 691 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 281 | 0 | 1 | 55.24 |  |
| exchange | 240 | 0 | 1 | 80.10 |  |
| fx | 247 | 0 | 0 | 84.36 |  |
| industry | 262 | 0 | 0 | 167.52 |  |
| location | 288 | 1 | 1 | 186.77 |  |
| team | 762 | 2 | 3 | 888.61 | none 12, samples 718 |
| team-ID | 241 | 0 | 0 | 169.95 |  |
| team-backprop | 249 | 0 | 0 | 42.89 |  |
| team-discovery | 239 | 0 | 0 | 94.45 | none 130 |
| team-forests | 266 | 0 | 0 | 1.12 |  |
| team-lamarck | 239 | 4 | 1 | 187.85 |  |
| team-ockham | 246 | 0 | 0 | 1.04 |  |
| team-terminal | 260 | 0 | 0 | 16.14 | samples 217 |
