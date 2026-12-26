# Producer return (producer-return-v1)

Generated: 2026-12-26T04:46:54.000Z | GRQ version: 1.2.269 | Window: 28 days | Half-life: 7 days

Coverage: 19058 rows, 2026-11-28T04:48:58.000Z → 2026-12-26T03:56:43.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-28T04:48:58.000Z | 2026-12-13T14:17:31.000Z | 5826 | 12.60 | 0.287068 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 1.13 | 0.893908 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T19:48:13.000Z | 376 | 0.37 | 0.963635 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-26T03:56:43.000Z | 55 | 0.03 | 0.996555 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 6 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 5 |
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
| sampler | 5 | 50 | 7 |
| discovery | 1 | 10 | 6 |
| team | 1 | 10 | 10 |
| team-ID | 1 | 10 | 10 |
| team-discovery | 1 | 10 | 10 |
| team-terminal | 1 | 10 | 10 |
| team-lamarck | 1 | 10 | 10 |
| team-backprop | 1 | 10 | 10 |
| team-forests | 1 | 10 | 10 |
| team-ockham | 1 | 10 | 10 |
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 55 |
| Ockham | 1 | 10 | 8 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 64 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.778368055555557 days of ledger coverage, 23 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.899930555555557 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.959652777777777 days of ledger coverage, 23 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1846 rows, 2026-11-28T05:12:15.000Z → 2026-12-25T23:53:06.000Z, 27.8 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 149 | 0 | 0 | 91.39 | 0 | 0 | 0 | 0 | 98 | 0 | 0 | 0 | dry-run 147, unset 2 | 51 | 0 |
| Forests | 364 | 11 | 0 | 315.30 | 120 | 115 | 0 | 0 | 233 | 0.00291374 | 0.0000355673 | 0.0000110522 | dry-run 357, unset 7 | 0 | 5 |
| IntelligentDesign | 127 | 0 | 1 | 297.64 | 69 | 15 | 0 | 0 | 0 | 0.000252482 | n/a | 5.535e-7 | dry-run 124, unset 3 | 57 | 54 |
| Lamarck | 233 | 0 | 0 | 197.72 | 20 | 19 | 0 | 0 | 213 | 0.000112575 | 0 | 5.85461e-7 | dry-run 225, unset 8 | 0 | 1 |
| Ockham | 105 | 0 | 1 | 85.20 | 19 | 18 | 0 | 0 | 85 | 0.0000401172 | n/a | 5.30783e-7 | dry-run 102, unset 3 | 0 | 1 |
| discovery | 128 | 0 | 0 | 108.38 | 9 | 7 | 2 | 51 | 0 | 0.0000188142 | 2.5345e-7 | 4.10315e-7 | dry-run 120, unset 8 | 66 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 118 | 96 | 0 | 15.62 |  |
| actualsValidation | 115 | 49 | 0 | 8.80 |  |
| fxDaily | 131 | 0 | 0 | 6.89 |  |
| quality | 117 | 17 | 1 | 106.85 | none 28 |
| snapshot | 126 | 0 | 0 | 34.10 | none 64, samples 3, skipped 59 |
| validation | 133 | 0 | 2 | 705.11 |  |

## other

Coverage: 3272 rows, 2026-11-28T04:50:17.000Z → 2026-12-26T02:51:16.000Z, 27.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 75 | 1 | 0 | 115.27 | 19 | 5 | 0 | 0 | 0 | 0.000013837 | n/a | 7.0634e-8 | unset 75 | 55 | 14 |
| learn | 482 | 0 | 0 | 617.43 | 46 | 0 | 0 | 0 | 435 | 0 | n/a | 0 | unset 482 | 1 | 46 |
| sampler | 730 | 277 | 1 | 1246.42 | 498 | 87 | 0 | 0 | 12 | 0.000129847 | 0.00000169833 | 1.78826e-7 | unset 730 | 30 | 411 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 9 | 3 | 0 | 560.23 |  |
| easy | 859 | 9 | 0 | 1267.48 |  |
| industry | 85 | 8 | 0 | 48.68 |  |
| location | 68 | 13 | 0 | 35.70 |  |
| scorer | 885 | 600 | 2 | 654.19 |  |
| worldUncertaintyIndex | 79 | 0 | 0 | 0.41 |  |

## rocket

Coverage: 5082 rows, 2026-11-28T04:48:58.000Z → 2026-12-26T02:24:52.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1281 | 0 | 4 | 1851.78 | 42 | 0 | 0 | 0 | 1221 | 0 | 0 | 0 | dry-run 1242, fallback-no-table 1, unset 38 | 12 | 42 |
| sampler | 3236 | 102 | 14 | 4096.16 | 3158 | 339 | 0 | 0 | 38 | 0.000624528 | 0.0000210448 | 2.68535e-7 | dry-run 3113, fallback-no-table 2, unset 121 | 23 | 2819 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 565 | 3 | 2 | 661.07 | none 3, samples 554 |

## sloth

Coverage: 8858 rows, 2026-11-28T04:54:49.000Z → 2026-12-26T03:56:43.000Z, 28.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 217 | 0 | 0 | 117.05 | 0 | 0 | 0 | 0 | 182 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 97, unset 5 | 35 | 0 |
| Forests | 2154 | 186 | 5 | 1733.96 | 709 | 674 | 0 | 0 | 1258 | 0.0261565 | 0.000144452 | 0.0000184379 | dry-run 58, fallback-ineligible 467, follow 1582, unset 47 | 0 | 35 |
| IntelligentDesign | 256 | 0 | 1 | 557.86 | 91 | 37 | 0 | 0 | 0 | 0.0000974972 | 0 | 1.91218e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 122, unset 8 | 164 | 54 |
| Lamarck | 433 | 0 | 0 | 372.44 | 29 | 29 | 0 | 0 | 404 | 0.000237869 | 0 | 5.2312e-7 | dry-run 34, fallback-ineligible 190, follow 190, unset 19 | 0 | 0 |
| Ockham | 406 | 0 | 2 | 340.01 | 127 | 114 | 0 | 0 | 277 | 0.000346941 | n/a | 9.1336e-7 | dry-run 14, fallback-ineligible 106, follow 273, unset 13 | 0 | 13 |
| discovery | 249 | 0 | 0 | 206.59 | 10 | 8 | 6 | 90 | 0 | 0.00000715324 | n/a | 9.72436e-8 | dry-run 12, fallback-ineligible 113, follow 111, unset 13 | 143 | 2 |
| discoveryReplay | 123 | 0 | 0 | 23.81 | 21 | 14 | 16 | 7 | 1 | 0.000356252 | 0 | 0.0000216022 | dry-run 14, fallback-ineligible 55, follow 45, unset 9 | 78 | 7 |
| sampler | 755 | 18 | 4 | 1022.09 | 716 | 20 | 0 | 0 | 25 | 0.0000611798 | 0 | 1.66066e-7 | dry-run 67, fallback-ineligible 558, follow 85, unset 45 | 9 | 696 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 317 | 0 | 2 | 61.78 |  |
| exchange | 266 | 0 | 1 | 91.46 |  |
| fx | 274 | 0 | 0 | 91.28 |  |
| industry | 284 | 0 | 0 | 181.26 |  |
| location | 309 | 1 | 1 | 200.38 |  |
| team | 843 | 2 | 4 | 982.43 | none 15, samples 807 |
| team-ID | 274 | 0 | 0 | 195.31 |  |
| team-backprop | 287 | 0 | 0 | 52.02 |  |
| team-discovery | 274 | 0 | 0 | 109.84 | no-candidate 2, none 166 |
| team-forests | 297 | 0 | 0 | 1.28 |  |
| team-lamarck | 270 | 4 | 1 | 212.86 |  |
| team-ockham | 279 | 0 | 0 | 1.20 |  |
| team-terminal | 291 | 0 | 0 | 18.20 | samples 242 |
