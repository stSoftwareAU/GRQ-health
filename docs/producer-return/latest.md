# Producer return (producer-return-v1)

Generated: 2026-12-29T20:52:40.000Z | GRQ version: 1.2.309 | Window: 28 days | Half-life: 7 days

Coverage: 19494 rows, 2026-12-01T20:54:21.000Z → 2026-12-29T20:02:42.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-01T20:54:21.000Z | 2026-12-13T14:17:31.000Z | 4436 | 16.27 | 0.199586 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 4.80 | 0.621496 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 4.01 | 0.67227 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-29T20:02:42.000Z | 1850 | 0.03 | 0.99657 |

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
| Forests | 3 | 30 | 50 |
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
| Forests | 4 | 40 | 61 |
| Ockham | 1 | 10 | 15 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 42 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.95449074074074 days of ledger coverage, 26 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.944444444444443 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.964131944444443 days of ledger coverage, 26 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1811 rows, 2026-12-01T20:59:30.000Z → 2026-12-29T19:53:58.000Z, 28.0 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 146 | 0 | 0 | 89.82 | 0 | 0 | 0 | 0 | 96 | 0 | 0 | 0 | dry-run 146 | 50 | 0 |
| Forests | 350 | 11 | 0 | 307.78 | 130 | 124 | 0 | 0 | 209 | 0.00382815 | 0.0000331716 | 0.0000167461 | dry-run 350 | 0 | 6 |
| IntelligentDesign | 127 | 0 | 1 | 290.96 | 72 | 19 | 0 | 0 | 0 | 0.000311779 | 0.00000360794 | 0.0000010147 | dry-run 127 | 54 | 53 |
| Lamarck | 232 | 0 | 0 | 197.96 | 19 | 19 | 0 | 0 | 213 | 0.000185912 | 0.00000312532 | 0.00000135398 | dry-run 232 | 0 | 0 |
| Ockham | 111 | 0 | 1 | 91.34 | 29 | 28 | 0 | 0 | 81 | 0.000180509 | 0.0000122353 | 0.00000388027 | dry-run 111 | 0 | 1 |
| discovery | 120 | 0 | 0 | 102.93 | 12 | 10 | 5 | 53 | 0 | 0.000024955 | 3.45995e-7 | 3.99376e-7 | dry-run 120 | 50 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 114 | 75 | 0 | 16.94 |  |
| actualsValidation | 110 | 32 | 0 | 8.82 |  |
| fxDaily | 126 | 0 | 0 | 6.82 |  |
| quality | 111 | 25 | 0 | 105.57 | none 26 |
| snapshot | 136 | 0 | 0 | 47.77 | no-candidate 6, none 64, samples 6, skipped 60 |
| validation | 128 | 0 | 1 | 711.17 |  |

## other

Coverage: 3286 rows, 2026-12-01T21:01:10.000Z → 2026-12-29T18:05:14.000Z, 27.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 59 | 1 | 0 | 94.08 | 16 | 3 | 0 | 0 | 0 | 0.0000100374 | 4.80945e-7 | 1.23647e-7 | unset 59 | 42 | 13 |
| learn | 486 | 0 | 0 | 618.00 | 52 | 0 | 0 | 0 | 433 | 0 | 0 | 0 | unset 486 | 0 | 52 |
| sampler | 789 | 274 | 1 | 1276.30 | 558 | 223 | 0 | 0 | 12 | 0.00104499 | 0.00000385084 | 0.00000146852 | unset 789 | 30 | 335 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 9 | 3 | 0 | 530.33 |  |
| easy | 867 | 9 | 0 | 1269.77 |  |
| industry | 75 | 8 | 0 | 42.53 |  |
| location | 64 | 13 | 0 | 33.14 |  |
| scorer | 865 | 490 | 1 | 651.11 |  |
| worldUncertaintyIndex | 72 | 0 | 0 | 0.44 |  |

## rocket

Coverage: 5157 rows, 2026-12-01T20:59:21.000Z → 2026-12-29T19:39:21.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1338 | 0 | 3 | 1862.39 | 70 | 0 | 0 | 0 | 1255 | 0 | 0 | 0 | dry-run 1337, fallback-no-table 1 | 8 | 70 |
| sampler | 3259 | 100 | 11 | 4083.41 | 3212 | 770 | 0 | 0 | 31 | 0.00326583 | 0.00000525627 | 0.00000156282 | dry-run 3258, fallback-no-table 1 | 4 | 2442 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 560 | 1 | 1 | 659.75 | none 4, samples 554 |

## sloth

Coverage: 9240 rows, 2026-12-01T20:54:21.000Z → 2026-12-29T20:02:42.000Z, 28.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 217 | 0 | 0 | 115.31 | 2 | 2 | 0 | 0 | 178 | 0.0000320226 | 0.00000185773 | 5.67995e-7 | fallback-ineligible 90, follow 127 | 37 | 0 |
| Forests | 2273 | 186 | 5 | 1841.01 | 881 | 843 | 0 | 0 | 1205 | 0.0328125 | 0.00003575 | 0.0000221955 | fallback-ineligible 410, follow 1863 | 0 | 38 |
| IntelligentDesign | 264 | 0 | 0 | 547.65 | 96 | 40 | 0 | 0 | 0 | 0.000175873 | 0.00000175889 | 5.59833e-7 | fallback-ineligible 100, fallback-no-table 1, follow 163 | 168 | 56 |
| Lamarck | 419 | 0 | 0 | 352.04 | 35 | 35 | 0 | 0 | 384 | 0.000441796 | 0.00000642448 | 0.00000217413 | fallback-ineligible 173, follow 246 | 0 | 0 |
| Ockham | 421 | 0 | 2 | 352.69 | 139 | 127 | 0 | 0 | 280 | 0.000790661 | 0.0000129634 | 0.00000374859 | fallback-ineligible 95, follow 326 | 0 | 12 |
| discovery | 241 | 0 | 0 | 205.52 | 21 | 19 | 16 | 91 | 0 | 0.0000731557 | 0.00000146218 | 7.94506e-7 | fallback-ineligible 96, follow 145 | 113 | 2 |
| discoveryReplay | 329 | 0 | 0 | 41.11 | 55 | 48 | 217 | 15 | 1 | 0.000579753 | 0.0000105411 | 0.0000145006 | fallback-ineligible 41, follow 288 | 41 | 7 |
| sampler | 621 | 18 | 1 | 840.62 | 598 | 53 | 0 | 0 | 19 | 0.000165196 | 0.0000028408 | 6.08529e-7 | fallback-ineligible 502, follow 119 | 2 | 545 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 334 | 0 | 2 | 65.30 |  |
| exchange | 285 | 0 | 0 | 104.70 |  |
| fx | 284 | 0 | 0 | 90.40 |  |
| industry | 313 | 0 | 0 | 200.92 |  |
| location | 322 | 1 | 1 | 208.90 |  |
| team | 861 | 0 | 2 | 1001.52 | none 16, samples 825 |
| team-ID | 277 | 0 | 0 | 201.32 |  |
| team-backprop | 318 | 0 | 0 | 59.48 |  |
| team-discovery | 280 | 0 | 1 | 117.55 | island 2, no-candidate 5, none 214 |
| team-forests | 294 | 0 | 0 | 1.30 |  |
| team-lamarck | 280 | 4 | 1 | 223.61 |  |
| team-ockham | 297 | 0 | 0 | 1.31 |  |
| team-terminal | 310 | 0 | 0 | 19.80 | samples 263 |
