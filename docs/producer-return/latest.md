# Producer return (producer-return-v1)

Generated: 2026-12-30T03:36:33.000Z | GRQ version: 1.2.314 | Window: 28 days | Half-life: 7 days

Coverage: 19505 rows, 2026-12-02T03:37:32.000Z → 2026-12-30T03:35:14.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-02T03:43:14.000Z | 2026-12-13T14:17:31.000Z | 4332 | 16.55 | 0.194119 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 5.08 | 0.604472 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 4.29 | 0.653856 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-30T02:11:27.000Z | 1972 | 0.06 | 0.994165 |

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
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 12 |
| Backprop | 1 | 10 | 7 |
| Forests | 4 | 40 | 61 |
| Ockham | 1 | 10 | 15 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 41 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.829074074074075 days of ledger coverage, 27 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.810208333333332 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.940219907407407 days of ledger coverage, 27 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1800 rows, 2026-12-02T04:28:38.000Z → 2026-12-30T00:22:30.000Z, 27.8 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 147 | 0 | 0 | 90.44 | 0 | 0 | 0 | 0 | 96 | 0 | 0 | 0 | dry-run 147 | 51 | 0 |
| Forests | 350 | 11 | 0 | 307.72 | 130 | 124 | 0 | 0 | 209 | 0.00385568 | 0.000032205 | 0.0000169188 | dry-run 350 | 0 | 6 |
| IntelligentDesign | 125 | 0 | 1 | 286.73 | 70 | 19 | 0 | 0 | 0 | 0.000311779 | 0.00000360794 | 0.00000103105 | dry-run 125 | 54 | 51 |
| Lamarck | 231 | 0 | 0 | 197.16 | 19 | 19 | 0 | 0 | 212 | 0.000185912 | 0.00000312532 | 0.00000136994 | dry-run 231 | 0 | 0 |
| Ockham | 109 | 0 | 1 | 89.74 | 29 | 28 | 0 | 0 | 79 | 0.000180509 | 0.0000113716 | 0.00000389967 | dry-run 109 | 0 | 1 |
| discovery | 119 | 0 | 0 | 101.81 | 12 | 10 | 5 | 53 | 0 | 0.000024955 | 3.45995e-7 | 3.99407e-7 | dry-run 119 | 49 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 111 | 72 | 0 | 16.88 |  |
| actualsValidation | 109 | 31 | 0 | 8.79 |  |
| fxDaily | 127 | 0 | 0 | 6.83 |  |
| quality | 108 | 25 | 0 | 105.53 | none 26 |
| snapshot | 136 | 0 | 0 | 47.77 | no-candidate 6, none 64, samples 6, skipped 60 |
| validation | 128 | 0 | 1 | 714.20 |  |

## other

Coverage: 3291 rows, 2026-12-02T03:43:14.000Z → 2026-12-30T03:35:14.000Z, 28.0 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 59 | 1 | 0 | 93.36 | 15 | 3 | 0 | 0 | 0 | 0.0000100374 | 4.17672e-7 | 1.2287e-7 | unset 59 | 43 | 12 |
| learn | 488 | 0 | 0 | 621.46 | 51 | 0 | 0 | 0 | 436 | 0 | 0 | 0 | unset 488 | 0 | 51 |
| sampler | 793 | 272 | 1 | 1275.93 | 562 | 233 | 0 | 0 | 12 | 0.00114176 | 0.0000040317 | 0.00000160815 | unset 793 | 30 | 329 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 9 | 3 | 0 | 530.33 |  |
| easy | 877 | 16 | 0 | 1273.54 |  |
| industry | 71 | 8 | 0 | 40.02 |  |
| location | 62 | 13 | 0 | 31.87 |  |
| scorer | 863 | 480 | 1 | 653.62 |  |
| worldUncertaintyIndex | 69 | 0 | 0 | 0.43 |  |

## rocket

Coverage: 5163 rows, 2026-12-02T03:49:35.000Z → 2026-12-29T23:16:17.000Z, 27.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1338 | 0 | 3 | 1856.26 | 73 | 0 | 0 | 0 | 1252 | 0 | 0 | 0 | dry-run 1337, fallback-no-table 1 | 8 | 73 |
| sampler | 3265 | 100 | 11 | 4087.66 | 3218 | 805 | 0 | 0 | 31 | 0.00332215 | 0.00000499195 | 0.00000159021 | dry-run 3264, fallback-no-table 1 | 4 | 2413 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 560 | 1 | 1 | 660.72 | none 4, samples 554 |

## sloth

Coverage: 9251 rows, 2026-12-02T03:37:32.000Z → 2026-12-30T02:11:27.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 219 | 0 | 0 | 116.88 | 2 | 2 | 0 | 0 | 180 | 0.0000320226 | 0.00000166818 | 5.59054e-7 | fallback-ineligible 89, follow 130 | 37 | 0 |
| Forests | 2280 | 186 | 5 | 1847.16 | 891 | 855 | 0 | 0 | 1202 | 0.0332834 | 0.0000354565 | 0.0000224518 | fallback-ineligible 399, follow 1881 | 0 | 36 |
| IntelligentDesign | 261 | 0 | 0 | 539.51 | 97 | 40 | 0 | 0 | 0 | 0.000175873 | 0.00000171103 | 5.676e-7 | fallback-ineligible 96, fallback-no-table 1, follow 164 | 164 | 57 |
| Lamarck | 419 | 0 | 0 | 352.09 | 38 | 38 | 0 | 0 | 381 | 0.000472194 | 0.00000661939 | 0.00000239667 | fallback-ineligible 167, follow 252 | 0 | 0 |
| Ockham | 426 | 0 | 2 | 356.58 | 140 | 128 | 0 | 0 | 284 | 0.000790672 | 0.0000116731 | 0.00000370852 | fallback-ineligible 94, follow 332 | 0 | 12 |
| discovery | 238 | 0 | 0 | 202.15 | 21 | 19 | 16 | 91 | 0 | 0.0000731557 | 0.00000146218 | 8.05039e-7 | fallback-ineligible 93, follow 145 | 110 | 2 |
| discoveryReplay | 339 | 0 | 0 | 41.98 | 55 | 48 | 228 | 15 | 1 | 0.000579753 | 0.000010104 | 0.0000140297 | fallback-ineligible 40, follow 299 | 40 | 7 |
| sampler | 609 | 18 | 1 | 824.13 | 588 | 55 | 0 | 0 | 17 | 0.000235108 | 0.00000446226 | 9.22417e-7 | fallback-ineligible 488, follow 121 | 2 | 533 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 336 | 0 | 2 | 65.92 |  |
| exchange | 287 | 0 | 0 | 105.61 |  |
| fx | 285 | 0 | 0 | 90.28 |  |
| industry | 317 | 0 | 0 | 203.34 |  |
| location | 324 | 1 | 1 | 210.23 |  |
| team | 853 | 0 | 2 | 992.00 | none 15, samples 818 |
| team-ID | 278 | 0 | 0 | 202.14 |  |
| team-backprop | 320 | 0 | 0 | 59.80 |  |
| team-discovery | 280 | 0 | 1 | 117.85 | island 2, no-candidate 7, none 215 |
| team-forests | 293 | 0 | 0 | 1.30 |  |
| team-lamarck | 279 | 4 | 1 | 222.92 |  |
| team-ockham | 297 | 0 | 0 | 1.31 |  |
| team-terminal | 311 | 0 | 0 | 20.05 | samples 264 |
