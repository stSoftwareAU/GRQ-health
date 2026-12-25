# Producer return (producer-return-v1)

Generated: 2026-12-25T10:02:00.000Z | GRQ version: 1.2.260 | Window: 28 days | Half-life: 7 days

Coverage: 18817 rows, 2026-11-27T16:56:36.000Z → 2026-12-25T08:46:59.000Z, 27.7 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 11.82 | 0.310155 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 0.35 | 0.965799 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T08:36:56.000Z | 103 | 0.06 | 0.994168 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 7 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 57 |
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
| discovery | 1 | 10 | 7 |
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
| Forests | 4 | 40 | 92 |
| Ockham | 1 | 10 | 15 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 15 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.4359375 days of ledger coverage, 22 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.649166666666666 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.572488425925926 days of ledger coverage, 22 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1827 rows, 2026-11-27T17:45:00.000Z → 2026-12-25T04:12:45.000Z, 27.4 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 144 | 0 | 0 | 87.31 | 0 | 0 | 0 | 0 | 97 | 0 | 0 | 0 | dry-run 141, unset 3 | 47 | 0 |
| Forests | 362 | 8 | 1 | 311.98 | 118 | 113 | 0 | 0 | 233 | 0.00265181 | 0 | 0.00000993298 | dry-run 350, unset 12 | 2 | 5 |
| IntelligentDesign | 125 | 0 | 1 | 292.48 | 66 | 14 | 0 | 0 | 0 | 0.000242288 | 0 | 5.22894e-7 | dry-run 120, unset 5 | 58 | 52 |
| Lamarck | 234 | 0 | 0 | 198.43 | 20 | 19 | 0 | 0 | 212 | 0.000112575 | n/a | 5.90766e-7 | dry-run 223, unset 11 | 2 | 1 |
| Ockham | 107 | 0 | 1 | 86.83 | 19 | 18 | 0 | 0 | 86 | 0.0000401172 | 0 | 5.26045e-7 | dry-run 102, unset 5 | 1 | 1 |
| discovery | 126 | 0 | 0 | 104.95 | 6 | 5 | 1 | 51 | 0 | 0.0000178774 | n/a | 4.45154e-7 | dry-run 116, unset 10 | 68 | 1 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 118 | 99 | 0 | 16.22 |  |
| actualsValidation | 113 | 49 | 0 | 8.71 |  |
| fxDaily | 125 | 0 | 0 | 6.69 |  |
| quality | 118 | 19 | 1 | 116.38 | none 28 |
| snapshot | 124 | 0 | 0 | 32.01 | none 63, samples 2, skipped 59 |
| validation | 131 | 0 | 2 | 694.08 |  |

## other

Coverage: 3243 rows, 2026-11-27T16:56:36.000Z → 2026-12-25T08:46:59.000Z, 27.7 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 75 | 1 | 0 | 113.78 | 18 | 5 | 0 | 0 | 0 | 0.000013837 | n/a | 7.34263e-8 | unset 75 | 56 | 13 |
| learn | 481 | 0 | 1 | 614.35 | 44 | 0 | 0 | 0 | 427 | 0 | 0 | 0 | unset 481 | 9 | 44 |
| sampler | 711 | 277 | 1 | 1220.50 | 466 | 71 | 0 | 0 | 12 | 1.15039e-7 | 0 | 1.56607e-10 | unset 711 | 43 | 395 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 10 | 3 | 0 | 656.08 |  |
| easy | 850 | 9 | 0 | 1255.90 |  |
| industry | 86 | 8 | 0 | 49.26 |  |
| location | 70 | 13 | 0 | 36.98 |  |
| scorer | 879 | 614 | 2 | 649.15 |  |
| worldUncertaintyIndex | 81 | 0 | 0 | 0.37 |  |

## rocket

Coverage: 5037 rows, 2026-11-27T17:02:08.000Z → 2026-12-25T08:36:56.000Z, 27.6 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1253 | 0 | 4 | 1813.93 | 35 | 0 | 0 | 0 | 1184 | 0 | 0 | 0 | dry-run 1198, fallback-no-table 1, unset 54 | 28 | 35 |
| sampler | 3223 | 102 | 14 | 4082.06 | 3081 | 300 | 0 | 0 | 38 | 0.000037243 | 0 | 1.50734e-8 | dry-run 3036, fallback-no-table 2, unset 185 | 87 | 2781 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 561 | 3 | 2 | 656.41 | none 3, samples 540 |

## sloth

Coverage: 8710 rows, 2026-11-27T17:03:58.000Z → 2026-12-25T06:48:21.000Z, 27.6 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 219 | 0 | 0 | 118.87 | 0 | 0 | 0 | 0 | 182 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 94, unset 10 | 37 | 0 |
| Forests | 2104 | 137 | 5 | 1714.86 | 704 | 669 | 0 | 0 | 1252 | 0.0145136 | 0 | 0.00000887324 | dry-run 58, fallback-ineligible 467, follow 1510, unset 69 | 6 | 35 |
| IntelligentDesign | 253 | 0 | 1 | 550.89 | 87 | 36 | 0 | 0 | 0 | 0.0000912625 | 0 | 1.78034e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 117, unset 10 | 165 | 51 |
| Lamarck | 431 | 0 | 0 | 373.03 | 27 | 27 | 0 | 0 | 397 | 0.000231822 | 0 | 5.10723e-7 | dry-run 34, fallback-ineligible 190, follow 178, unset 29 | 7 | 0 |
| Ockham | 396 | 0 | 2 | 331.66 | 124 | 112 | 0 | 0 | 269 | 0.000344513 | 0 | 9.4332e-7 | dry-run 14, fallback-ineligible 106, follow 261, unset 15 | 1 | 12 |
| discovery | 248 | 0 | 0 | 204.85 | 8 | 7 | 6 | 90 | 0 | 0.00000693596 | 0 | 9.99228e-8 | dry-run 12, fallback-ineligible 113, follow 108, unset 15 | 144 | 1 |
| discoveryReplay | 97 | 0 | 0 | 13.62 | 9 | 7 | 7 | 2 | 0 | 0.00000607839 | 0 | 9.23169e-7 | dry-run 14, fallback-ineligible 55, follow 18, unset 10 | 79 | 2 |
| sampler | 773 | 18 | 4 | 1047.19 | 709 | 15 | 0 | 0 | 25 | 0.00000689766 | 0 | 1.74567e-8 | dry-run 67, fallback-ineligible 558, follow 78, unset 70 | 34 | 694 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 314 | 0 | 2 | 61.13 |  |
| exchange | 262 | 0 | 1 | 89.40 |  |
| fx | 271 | 0 | 0 | 90.84 |  |
| industry | 284 | 0 | 0 | 181.42 |  |
| location | 309 | 1 | 1 | 200.37 |  |
| team | 829 | 2 | 4 | 966.44 | none 15, samples 779 |
| team-ID | 269 | 0 | 0 | 190.30 |  |
| team-backprop | 277 | 0 | 0 | 48.87 |  |
| team-discovery | 268 | 0 | 0 | 106.89 | none 159 |
| team-forests | 290 | 0 | 0 | 1.24 |  |
| team-lamarck | 259 | 4 | 1 | 204.05 |  |
| team-ockham | 276 | 0 | 0 | 1.17 |  |
| team-terminal | 281 | 0 | 0 | 17.42 | samples 232 |
