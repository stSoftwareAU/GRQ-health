# Producer return (producer-return-v1)

Generated: 2026-12-29T14:48:40.000Z | GRQ version: 1.2.309 | Window: 28 days | Half-life: 7 days

Coverage: 19465 rows, 2026-12-01T14:49:30.000Z → 2026-12-29T13:56:58.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-01T14:51:39.000Z | 2026-12-13T14:17:31.000Z | 4530 | 16.02 | 0.204645 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 4.55 | 0.637248 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 3.76 | 0.68931 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-29T13:34:12.000Z | 1739 | 0.05 | 0.994892 |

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
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 49 |
| Ockham | 1 | 10 | 15 |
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
| sampler | 5 | 50 | 8 |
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
| Backprop | 1 | 10 | 8 |
| Forests | 4 | 40 | 60 |
| Ockham | 1 | 10 | 15 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 43 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.85902777777778 days of ledger coverage, 26 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.939641203703705 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.873622685185186 days of ledger coverage, 26 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1799 rows, 2026-12-01T15:47:19.000Z → 2026-12-29T12:24:19.000Z, 27.9 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 146 | 0 | 0 | 89.82 | 0 | 0 | 0 | 0 | 96 | 0 | 0 | 0 | dry-run 146 | 50 | 0 |
| Forests | 351 | 11 | 0 | 309.07 | 131 | 125 | 0 | 0 | 209 | 0.00380137 | 0.000032344 | 0.0000161725 | dry-run 351 | 0 | 6 |
| IntelligentDesign | 127 | 0 | 1 | 290.34 | 72 | 19 | 0 | 0 | 0 | 0.000309016 | 0.00000378875 | 9.88562e-7 | dry-run 127 | 54 | 53 |
| Lamarck | 231 | 0 | 0 | 197.14 | 18 | 18 | 0 | 0 | 213 | 0.000169297 | 0.00000273583 | 0.00000117278 | dry-run 231 | 0 | 0 |
| Ockham | 110 | 0 | 1 | 90.50 | 29 | 28 | 0 | 0 | 80 | 0.000180509 | 0.0000130838 | 0.00000388769 | dry-run 110 | 0 | 1 |
| discovery | 118 | 0 | 0 | 99.76 | 12 | 10 | 3 | 53 | 0 | 0.000024955 | 4.11934e-7 | 4.29467e-7 | dry-run 118 | 50 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 113 | 77 | 0 | 16.53 |  |
| actualsValidation | 108 | 33 | 0 | 8.83 |  |
| fxDaily | 125 | 0 | 0 | 6.68 |  |
| quality | 110 | 24 | 0 | 105.15 | none 26 |
| snapshot | 131 | 0 | 0 | 45.63 | no-candidate 2, none 64, samples 6, skipped 59 |
| validation | 129 | 0 | 1 | 714.64 |  |

## other

Coverage: 3292 rows, 2026-12-01T15:01:18.000Z → 2026-12-29T13:56:58.000Z, 28.0 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 60 | 1 | 0 | 95.15 | 16 | 3 | 0 | 0 | 0 | 0.0000100374 | 4.80945e-7 | 1.21167e-7 | unset 60 | 43 | 13 |
| learn | 491 | 0 | 0 | 624.29 | 53 | 0 | 0 | 0 | 437 | 0 | 0 | 0 | unset 491 | 0 | 53 |
| sampler | 785 | 277 | 1 | 1281.34 | 553 | 211 | 0 | 0 | 12 | 0.000931045 | 0.00000360633 | 0.00000130363 | unset 785 | 30 | 342 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 10 | 3 | 0 | 626.18 |  |
| easy | 863 | 9 | 0 | 1264.47 |  |
| industry | 75 | 8 | 0 | 42.53 |  |
| location | 65 | 13 | 0 | 33.81 |  |
| scorer | 872 | 497 | 1 | 657.04 |  |
| worldUncertaintyIndex | 71 | 0 | 0 | 0.44 |  |

## rocket

Coverage: 5170 rows, 2026-12-01T15:01:07.000Z → 2026-12-29T13:34:12.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1339 | 0 | 3 | 1867.26 | 69 | 0 | 0 | 0 | 1257 | 0 | 0 | 0 | dry-run 1338, fallback-no-table 1 | 8 | 69 |
| sampler | 3273 | 101 | 11 | 4101.41 | 3224 | 750 | 0 | 0 | 32 | 0.00320549 | 0.00000537006 | 0.00000151695 | dry-run 3272, fallback-no-table 1 | 4 | 2474 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 558 | 1 | 1 | 657.15 | none 4, samples 552 |

## sloth

Coverage: 9204 rows, 2026-12-01T14:49:30.000Z → 2026-12-29T11:47:31.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 217 | 0 | 0 | 115.77 | 2 | 2 | 0 | 0 | 178 | 0.0000320226 | 0.00000195369 | 5.63179e-7 | fallback-ineligible 92, follow 125 | 37 | 0 |
| Forests | 2261 | 186 | 5 | 1830.18 | 868 | 829 | 0 | 0 | 1206 | 0.0325576 | 0.0000372977 | 0.0000221833 | fallback-ineligible 420, follow 1841 | 0 | 39 |
| IntelligentDesign | 264 | 0 | 0 | 551.52 | 96 | 40 | 0 | 0 | 0 | 0.00017839 | 0.00000179348 | 5.54283e-7 | fallback-ineligible 102, fallback-no-table 1, follow 161 | 168 | 56 |
| Lamarck | 416 | 0 | 0 | 349.47 | 33 | 33 | 0 | 0 | 383 | 0.000438499 | 0.00000720902 | 0.0000021877 | fallback-ineligible 177, follow 239 | 0 | 0 |
| Ockham | 419 | 0 | 2 | 351.20 | 138 | 126 | 0 | 0 | 279 | 0.000772458 | 0.000013526 | 0.00000364926 | fallback-ineligible 97, follow 322 | 0 | 12 |
| discovery | 244 | 0 | 0 | 208.30 | 21 | 19 | 16 | 91 | 0 | 0.0000731557 | 0.00000159836 | 8.16526e-7 | fallback-ineligible 102, follow 142 | 116 | 2 |
| discoveryReplay | 311 | 0 | 0 | 39.87 | 55 | 48 | 198 | 15 | 1 | 0.000579753 | 0.000011237 | 0.0000151871 | fallback-ineligible 42, follow 269 | 42 | 7 |
| sampler | 629 | 18 | 1 | 851.19 | 606 | 53 | 0 | 0 | 19 | 0.000165196 | 0.0000028408 | 5.94147e-7 | fallback-ineligible 510, follow 119 | 2 | 553 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 335 | 0 | 2 | 65.43 |  |
| exchange | 282 | 0 | 0 | 103.23 |  |
| fx | 283 | 0 | 0 | 90.16 |  |
| industry | 307 | 0 | 0 | 196.74 |  |
| location | 319 | 1 | 1 | 206.94 |  |
| team | 860 | 0 | 2 | 1000.10 | none 17, samples 823 |
| team-ID | 277 | 0 | 0 | 201.19 |  |
| team-backprop | 318 | 0 | 0 | 59.31 |  |
| team-discovery | 280 | 0 | 1 | 117.04 | island 2, no-candidate 5, none 212 |
| team-forests | 296 | 0 | 0 | 1.31 |  |
| team-lamarck | 284 | 4 | 1 | 226.89 |  |
| team-ockham | 293 | 0 | 0 | 1.29 |  |
| team-terminal | 309 | 0 | 0 | 19.84 | samples 262 |
