# Producer return (producer-return-v1)

Generated: 2026-12-29T08:48:15.000Z | GRQ version: 1.2.307 | Window: 28 days | Half-life: 7 days

Coverage: 19382 rows, 2026-12-01T08:48:53.000Z → 2026-12-29T07:59:09.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-01T08:49:40.000Z | 2026-12-13T14:17:31.000Z | 4623 | 15.77 | 0.20978 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 4.30 | 0.653239 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 3.51 | 0.706607 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-29T07:59:09.000Z | 1585 | 0.03 | 0.996629 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 6 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 49 |
| Ockham | 1 | 10 | 16 |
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
| discovery | 1 | 10 | 8 |
| team | 1 | 10 | 10 |
| team-ID | 1 | 10 | 10 |
| team-discovery | 1 | 10 | 10 |
| team-terminal | 1 | 10 | 10 |
| team-lamarck | 1 | 10 | 10 |
| team-backprop | 1 | 10 | 10 |
| team-forests | 1 | 10 | 10 |
| team-ockham | 1 | 10 | 10 |
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 11 |
| Backprop | 1 | 10 | 7 |
| Forests | 4 | 40 | 61 |
| Ockham | 1 | 10 | 15 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 44 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.92337962962963 days of ledger coverage, 26 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.89702546296296 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.78724537037037 days of ledger coverage, 26 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1802 rows, 2026-12-01T09:49:29.000Z → 2026-12-29T07:59:09.000Z, 27.9 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 146 | 0 | 0 | 90.18 | 0 | 0 | 0 | 0 | 95 | 0 | 0 | 0 | dry-run 146 | 51 | 0 |
| Forests | 352 | 11 | 0 | 309.36 | 132 | 126 | 0 | 0 | 209 | 0.00377292 | 0.000032563 | 0.0000158849 | dry-run 352 | 0 | 6 |
| IntelligentDesign | 125 | 0 | 1 | 285.71 | 71 | 17 | 0 | 0 | 0 | 0.000283944 | 0.00000371061 | 8.38905e-7 | dry-run 125 | 53 | 54 |
| Lamarck | 228 | 0 | 0 | 194.52 | 17 | 17 | 0 | 0 | 211 | 0.000167479 | 0.00000295302 | 0.0000011754 | dry-run 228 | 0 | 0 |
| Ockham | 109 | 0 | 1 | 89.51 | 28 | 27 | 0 | 0 | 80 | 0.000180434 | 0.0000142467 | 0.0000039147 | dry-run 109 | 0 | 1 |
| discovery | 120 | 0 | 0 | 102.18 | 12 | 10 | 3 | 53 | 0 | 0.000024955 | 4.11934e-7 | 4.28121e-7 | dry-run 120 | 52 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 115 | 79 | 0 | 16.59 |  |
| actualsValidation | 110 | 35 | 0 | 8.87 |  |
| fxDaily | 125 | 0 | 0 | 6.68 |  |
| quality | 111 | 24 | 0 | 105.17 | none 26 |
| snapshot | 131 | 0 | 0 | 45.63 | no-candidate 2, none 64, samples 6, skipped 59 |
| validation | 130 | 0 | 1 | 717.99 |  |

## other

Coverage: 3282 rows, 2026-12-01T08:55:17.000Z → 2026-12-29T06:20:06.000Z, 27.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 63 | 1 | 0 | 101.03 | 17 | 3 | 0 | 0 | 0 | 0.0000100374 | 4.80945e-7 | 1.16284e-7 | unset 63 | 45 | 14 |
| learn | 490 | 0 | 0 | 620.62 | 52 | 0 | 0 | 0 | 437 | 0 | 0 | 0 | unset 490 | 0 | 52 |
| sampler | 776 | 277 | 1 | 1264.68 | 545 | 200 | 0 | 0 | 12 | 0.000810875 | 0.00000344161 | 0.00000115113 | unset 776 | 29 | 345 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 10 | 3 | 0 | 626.18 |  |
| easy | 865 | 9 | 0 | 1267.74 |  |
| industry | 74 | 8 | 0 | 41.91 |  |
| location | 64 | 13 | 0 | 33.14 |  |
| scorer | 869 | 504 | 1 | 654.43 |  |
| worldUncertaintyIndex | 71 | 0 | 0 | 0.44 |  |

## rocket

Coverage: 5167 rows, 2026-12-01T09:05:13.000Z → 2026-12-29T06:36:56.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1333 | 0 | 3 | 1862.05 | 65 | 0 | 0 | 0 | 1255 | 0 | 0 | 0 | dry-run 1332, fallback-no-table 1 | 8 | 65 |
| sampler | 3271 | 101 | 11 | 4101.81 | 3221 | 716 | 0 | 0 | 33 | 0.00310027 | 0.0000056325 | 0.00000146762 | dry-run 3270, fallback-no-table 1 | 4 | 2505 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 563 | 1 | 1 | 663.06 | none 4, samples 557 |

## sloth

Coverage: 9131 rows, 2026-12-01T08:48:53.000Z → 2026-12-29T03:42:31.000Z, 27.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 212 | 0 | 0 | 115.29 | 1 | 1 | 0 | 0 | 173 | 0.0000159903 | 0.00000107183 | 2.82813e-7 | fallback-ineligible 93, follow 119 | 38 | 0 |
| Forests | 2241 | 186 | 5 | 1812.26 | 840 | 804 | 0 | 0 | 1214 | 0.0319846 | 0.00003953 | 0.0000220998 | fallback-ineligible 433, follow 1808 | 0 | 36 |
| IntelligentDesign | 264 | 0 | 0 | 550.65 | 97 | 41 | 0 | 0 | 0 | 0.000178768 | 0.00000186956 | 5.52359e-7 | fallback-ineligible 103, fallback-no-table 1, follow 160 | 167 | 56 |
| Lamarck | 415 | 0 | 0 | 348.34 | 33 | 33 | 0 | 0 | 382 | 0.000391736 | 0.0000063393 | 0.00000188344 | fallback-ineligible 178, follow 237 | 0 | 0 |
| Ockham | 421 | 0 | 2 | 353.11 | 138 | 126 | 0 | 0 | 281 | 0.000772458 | 0.0000140907 | 0.0000036158 | fallback-ineligible 101, follow 320 | 0 | 12 |
| discovery | 243 | 0 | 0 | 206.78 | 18 | 16 | 16 | 91 | 0 | 0.0000727547 | 0.0000017967 | 8.47647e-7 | fallback-ineligible 105, follow 138 | 118 | 2 |
| discoveryReplay | 292 | 0 | 0 | 38.12 | 47 | 40 | 183 | 15 | 1 | 0.000550964 | 0.0000109836 | 0.0000153757 | fallback-ineligible 46, follow 246 | 46 | 7 |
| sampler | 639 | 18 | 1 | 864.32 | 615 | 49 | 0 | 0 | 20 | 0.000158428 | 0.00000299431 | 5.60624e-7 | fallback-ineligible 524, follow 115 | 2 | 566 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 333 | 0 | 2 | 64.69 |  |
| exchange | 280 | 0 | 0 | 102.32 |  |
| fx | 280 | 0 | 0 | 90.12 |  |
| industry | 304 | 0 | 0 | 194.88 |  |
| location | 315 | 1 | 1 | 204.35 |  |
| team | 852 | 0 | 2 | 992.81 | none 17, samples 817 |
| team-ID | 275 | 0 | 0 | 199.82 |  |
| team-backprop | 316 | 0 | 0 | 58.87 |  |
| team-discovery | 276 | 0 | 1 | 115.14 | island 1, no-candidate 4, none 208 |
| team-forests | 297 | 0 | 0 | 1.30 |  |
| team-lamarck | 281 | 4 | 1 | 224.31 |  |
| team-ockham | 289 | 0 | 0 | 1.27 |  |
| team-terminal | 306 | 0 | 0 | 19.69 | samples 259 |
