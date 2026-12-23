# Producer return (producer-return-v1)

Generated: 2026-12-23T19:55:29.000Z | GRQ version: 1.2.241 | Window: 28 days | Half-life: 7 days

Coverage: 17583 rows, 2026-11-27T16:56:36.000Z → 2026-12-23T18:38:57.000Z, 26.1 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 10.23 | 0.362964 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-23T18:38:57.000Z | 4331 | 0.05 | 0.994751 |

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
| Lamarck | 2 | 20 | 11 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 100 |
| Ockham | 1 | 10 | 17 |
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

Follow: eligible: 25.959976851851852 days of ledger coverage, 20 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 26.03553240740741 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 26.06596064814815 days of ledger coverage, 20 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 12 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 13 | 0 | 5993.6 | 0 |

Follow share in the after-window: 2028 of 2167 producer runs (93.6%)

## elephant

Coverage: 1734 rows, 2026-11-27T17:45:00.000Z → 2026-12-23T16:47:22.000Z, 26.0 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 132 | 0 | 0 | 78.87 | 0 | 0 | 0 | 0 | 93 | 0 | 0 | 0 | dry-run 129, unset 3 | 39 | 0 |
| Forests | 348 | 1 | 1 | 304.33 | 118 | 113 | 0 | 0 | 226 | 0.00265181 | 0.0000122523 | 0.0000101842 | dry-run 336, unset 12 | 2 | 5 |
| IntelligentDesign | 114 | 0 | 1 | 264.69 | 62 | 14 | 0 | 0 | 0 | 0.000242288 | 2.6718e-7 | 6.45203e-7 | dry-run 109, unset 5 | 51 | 48 |
| Lamarck | 219 | 0 | 0 | 185.64 | 20 | 19 | 0 | 0 | 197 | 0.000112575 | 7.25929e-7 | 6.54657e-7 | dry-run 208, unset 11 | 2 | 1 |
| Ockham | 99 | 0 | 1 | 79.64 | 14 | 13 | 0 | 0 | 83 | 0.0000361716 | 6.06968e-7 | 5.15143e-7 | dry-run 94, unset 5 | 1 | 1 |
| discovery | 118 | 0 | 0 | 91.13 | 2 | 1 | 0 | 49 | 0 | 7.48925e-7 | 5.45897e-8 | 2.66907e-8 | dry-run 108, unset 10 | 67 | 1 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 111 | 99 | 0 | 14.17 |  |
| actualsValidation | 108 | 49 | 0 | 8.44 |  |
| fxDaily | 120 | 0 | 0 | 6.17 |  |
| quality | 113 | 18 | 1 | 104.88 | none 26 |
| snapshot | 124 | 0 | 0 | 32.01 | none 63, samples 2, skipped 59 |
| validation | 128 | 0 | 2 | 673.59 |  |

## other

Coverage: 3069 rows, 2026-11-27T16:56:36.000Z → 2026-12-23T18:25:14.000Z, 26.1 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 72 | 1 | 0 | 106.55 | 18 | 5 | 0 | 0 | 0 | 0.000013837 | 0 | 8.90162e-8 | unset 72 | 53 | 13 |
| learn | 463 | 0 | 1 | 580.35 | 44 | 0 | 0 | 0 | 409 | 0 | 0 | 0 | unset 463 | 9 | 44 |
| sampler | 663 | 277 | 1 | 1126.31 | 420 | 31 | 0 | 0 | 11 | 1.22004e-8 | 2.96396e-11 | 1.81762e-11 | unset 663 | 42 | 389 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 8 | 2 | 0 | 590.10 |  |
| easy | 801 | 9 | 0 | 1187.63 |  |
| industry | 82 | 8 | 0 | 46.64 |  |
| location | 68 | 13 | 0 | 35.66 |  |
| scorer | 833 | 614 | 2 | 607.27 |  |
| worldUncertaintyIndex | 79 | 0 | 0 | 0.35 |  |

## rocket

Coverage: 4728 rows, 2026-11-27T17:02:08.000Z → 2026-12-23T17:53:18.000Z, 26.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1185 | 0 | 4 | 1720.19 | 33 | 0 | 0 | 0 | 1122 | 0 | 0 | 0 | dry-run 1130, fallback-no-table 1, unset 54 | 25 | 33 |
| sampler | 3018 | 102 | 13 | 3833.25 | 2880 | 133 | 0 | 0 | 35 | 0.0000184785 | 1.26417e-8 | 7.94683e-9 | dry-run 2831, fallback-no-table 2, unset 185 | 87 | 2747 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 525 | 3 | 1 | 614.52 | none 2, samples 506 |

## sloth

Coverage: 8052 rows, 2026-11-27T17:03:58.000Z → 2026-12-23T18:38:57.000Z, 26.1 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 204 | 0 | 0 | 110.93 | 0 | 0 | 0 | 0 | 168 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 79, unset 10 | 36 | 0 |
| Forests | 1900 | 0 | 5 | 1643.43 | 704 | 669 | 0 | 0 | 1185 | 0.0145136 | 0.0000098634 | 0.00000935652 | dry-run 58, fallback-ineligible 467, follow 1306, unset 69 | 6 | 35 |
| IntelligentDesign | 233 | 0 | 1 | 506.86 | 79 | 34 | 0 | 0 | 0 | 0.0000907564 | 2.33271e-7 | 2.00849e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 97, unset 10 | 153 | 45 |
| Lamarck | 411 | 0 | 0 | 356.69 | 26 | 26 | 0 | 0 | 378 | 0.000229436 | 3.90368e-7 | 5.53811e-7 | dry-run 34, fallback-ineligible 190, follow 158, unset 29 | 7 | 0 |
| Ockham | 361 | 0 | 2 | 302.36 | 111 | 106 | 0 | 0 | 247 | 0.000339057 | 9.87394e-7 | 0.0000010605 | dry-run 14, fallback-ineligible 106, follow 226, unset 15 | 1 | 5 |
| discovery | 231 | 0 | 0 | 180.56 | 1 | 1 | 0 | 90 | 0 | 3.40117e-7 | 1.96739e-8 | 6.97325e-9 | dry-run 12, fallback-ineligible 113, follow 91, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 765 | 18 | 4 | 1037.34 | 701 | 10 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 70, unset 70 | 34 | 691 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 289 | 0 | 1 | 56.69 |  |
| exchange | 241 | 0 | 1 | 80.50 |  |
| fx | 251 | 0 | 0 | 85.41 |  |
| industry | 263 | 0 | 0 | 168.15 |  |
| location | 292 | 1 | 1 | 189.37 |  |
| team | 772 | 2 | 3 | 900.97 | none 12, samples 728 |
| team-ID | 242 | 0 | 0 | 170.68 |  |
| team-backprop | 251 | 0 | 0 | 43.32 |  |
| team-discovery | 242 | 0 | 0 | 95.96 | none 133 |
| team-forests | 269 | 0 | 0 | 1.13 |  |
| team-lamarck | 241 | 4 | 1 | 189.48 |  |
| team-ockham | 254 | 0 | 0 | 1.07 |  |
| team-terminal | 260 | 0 | 0 | 16.14 | samples 217 |
