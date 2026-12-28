# Producer return (producer-return-v1)

Generated: 2026-12-28T14:08:55.000Z | GRQ version: 1.2.301 | Window: 28 days | Half-life: 7 days

Coverage: 19392 rows, 2026-11-30T14:09:08.000Z → 2026-12-28T12:35:20.000Z, 27.9 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-30T14:09:08.000Z | 2026-12-13T14:17:31.000Z | 4932 | 14.99 | 0.226565 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 3.52 | 0.705505 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 2.73 | 0.763143 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-28T12:28:59.000Z | 1247 | 0.07 | 0.993152 |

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
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 63 |
| Ockham | 1 | 10 | 14 |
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

Follow: eligible: 27.8975 days of ledger coverage, 25 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.93045138888889 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.871574074074076 days of ledger coverage, 25 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1836 rows, 2026-11-30T14:45:40.000Z → 2026-12-28T12:18:04.000Z, 27.9 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 150 | 0 | 0 | 91.42 | 0 | 0 | 0 | 0 | 101 | 0 | 0 | 0 | dry-run 150 | 49 | 0 |
| Forests | 356 | 11 | 0 | 311.51 | 127 | 121 | 0 | 0 | 218 | 0.00370348 | 0.0000372025 | 0.0000154496 | dry-run 356 | 0 | 6 |
| IntelligentDesign | 127 | 0 | 1 | 290.37 | 72 | 18 | 0 | 0 | 0 | 0.000286367 | 0.00000367011 | 7.93527e-7 | dry-run 127 | 54 | 54 |
| Lamarck | 236 | 0 | 0 | 201.20 | 22 | 22 | 0 | 0 | 214 | 0.000180668 | 0.00000368816 | 0.00000118844 | dry-run 236 | 0 | 0 |
| Ockham | 111 | 0 | 1 | 91.10 | 27 | 26 | 0 | 0 | 83 | 0.000180302 | 0.0000155716 | 0.00000373657 | dry-run 111 | 0 | 1 |
| discovery | 123 | 0 | 0 | 105.31 | 12 | 10 | 3 | 52 | 0 | 0.000024955 | 4.48366e-7 | 4.38651e-7 | dry-run 123 | 56 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 116 | 83 | 0 | 16.64 |  |
| actualsValidation | 109 | 39 | 0 | 8.74 |  |
| fxDaily | 127 | 0 | 0 | 6.86 |  |
| quality | 116 | 22 | 0 | 103.80 | none 27 |
| snapshot | 135 | 0 | 0 | 45.58 | no-candidate 2, none 70, samples 4, skipped 59 |
| validation | 130 | 0 | 1 | 708.28 |  |

## other

Coverage: 3291 rows, 2026-11-30T14:18:24.000Z → 2026-12-28T12:35:20.000Z, 27.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 68 | 1 | 0 | 108.45 | 19 | 5 | 0 | 0 | 0 | 0.0000152828 | 7.04688e-7 | 1.37023e-7 | unset 68 | 48 | 14 |
| learn | 491 | 0 | 0 | 621.27 | 53 | 0 | 0 | 0 | 437 | 0 | 0 | 0 | unset 491 | 0 | 53 |
| sampler | 764 | 277 | 1 | 1258.25 | 533 | 175 | 0 | 0 | 13 | 0.000703322 | 0.00000377755 | 9.98542e-7 | unset 764 | 28 | 358 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 10 | 3 | 0 | 626.18 |  |
| easy | 864 | 9 | 0 | 1267.54 |  |
| industry | 78 | 8 | 0 | 44.49 |  |
| location | 65 | 13 | 0 | 33.78 |  |
| scorer | 879 | 529 | 1 | 655.61 |  |
| worldUncertaintyIndex | 72 | 0 | 0 | 0.41 |  |

## rocket

Coverage: 5155 rows, 2026-11-30T14:09:08.000Z → 2026-12-28T12:28:59.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1319 | 0 | 3 | 1856.06 | 55 | 0 | 0 | 0 | 1251 | 0 | 0 | 0 | dry-run 1318, fallback-no-table 1 | 8 | 55 |
| sampler | 3271 | 101 | 11 | 4109.72 | 3220 | 622 | 0 | 0 | 34 | 0.00258555 | 0.00000597932 | 0.00000119996 | dry-run 3270, fallback-no-table 1 | 4 | 2598 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 565 | 1 | 1 | 663.55 | none 4, samples 559 |

## sloth

Coverage: 9110 rows, 2026-11-30T14:12:12.000Z → 2026-12-28T11:07:16.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 215 | 0 | 0 | 116.13 | 0 | 0 | 0 | 0 | 177 | 0 | 0 | 0 | fallback-ineligible 100, follow 115 | 38 | 0 |
| Forests | 2221 | 186 | 5 | 1791.92 | 803 | 769 | 0 | 0 | 1231 | 0.030746 | 0.0000435476 | 0.0000214497 | dry-run 2, fallback-ineligible 467, follow 1752 | 0 | 34 |
| IntelligentDesign | 266 | 0 | 0 | 560.13 | 100 | 43 | 0 | 0 | 0 | 0.000181825 | 0.00000209384 | 5.21729e-7 | fallback-ineligible 112, fallback-no-table 1, follow 153 | 166 | 57 |
| Lamarck | 418 | 0 | 0 | 351.59 | 33 | 33 | 0 | 0 | 385 | 0.00038433 | 0.00000744686 | 0.00000179183 | fallback-ineligible 190, follow 228 | 0 | 0 |
| Ockham | 406 | 0 | 2 | 339.18 | 127 | 115 | 0 | 0 | 277 | 0.000638985 | 0.0000191942 | 0.00000303482 | fallback-ineligible 106, follow 300 | 0 | 12 |
| discovery | 248 | 0 | 0 | 210.30 | 17 | 15 | 15 | 91 | 0 | 0.0000724595 | 0.00000207855 | 8.55414e-7 | fallback-ineligible 113, follow 135 | 125 | 2 |
| discoveryReplay | 273 | 0 | 0 | 35.38 | 43 | 36 | 159 | 15 | 1 | 0.000463383 | 0.00000749006 | 0.0000142835 | fallback-ineligible 55, follow 218 | 55 | 7 |
| sampler | 669 | 18 | 1 | 906.71 | 645 | 40 | 0 | 0 | 20 | 0.0000856447 | 0.00000105636 | 2.62371e-7 | dry-run 5, fallback-ineligible 558, follow 106 | 2 | 605 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 337 | 0 | 2 | 65.26 |  |
| exchange | 280 | 0 | 0 | 100.99 |  |
| fx | 279 | 0 | 0 | 89.96 |  |
| industry | 303 | 0 | 0 | 193.94 |  |
| location | 311 | 1 | 1 | 201.76 |  |
| team | 856 | 0 | 2 | 997.02 | none 16, samples 823 |
| team-ID | 281 | 0 | 0 | 201.92 |  |
| team-backprop | 307 | 0 | 0 | 56.79 |  |
| team-discovery | 271 | 0 | 1 | 112.71 | island 1, no-candidate 3, none 201 |
| team-forests | 297 | 0 | 0 | 1.31 |  |
| team-lamarck | 286 | 4 | 1 | 227.60 |  |
| team-ockham | 288 | 0 | 0 | 1.25 |  |
| team-terminal | 298 | 0 | 0 | 18.83 | samples 251 |
