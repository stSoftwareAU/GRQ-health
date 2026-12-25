# Producer return (producer-return-v1)

Generated: 2026-12-25T03:34:30.000Z | GRQ version: 1.2.260 | Window: 28 days | Half-life: 7 days

Coverage: 18528 rows, 2026-11-27T16:56:36.000Z → 2026-12-25T02:51:44.000Z, 27.4 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 11.55 | 0.318531 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T00:07:50.000Z | 4896 | 0.14 | 0.985889 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:14:32.000Z | 2026-12-25T02:03:03.000Z | 7 | 0.06 | 0.993731 |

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
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 56 |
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
| Forests | 4 | 40 | 90 |
| Ockham | 1 | 10 | 15 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 17 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.11105324074074 days of ledger coverage, 22 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.33568287037037 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.408171296296295 days of ledger coverage, 22 dated history files with derived weights, verdict pass

Verdict: pass (computed) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1802 rows, 2026-11-27T17:45:00.000Z → 2026-12-24T20:24:55.000Z, 27.1 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 142 | 0 | 0 | 85.50 | 0 | 0 | 0 | 0 | 97 | 0 | n/a | 0 | dry-run 139, unset 3 | 45 | 0 |
| Forests | 357 | 3 | 1 | 311.35 | 118 | 113 | 0 | 0 | 233 | 0.00265181 | n/a | 0.00000995964 | dry-run 345, unset 12 | 2 | 5 |
| IntelligentDesign | 121 | 0 | 1 | 283.62 | 64 | 14 | 0 | 0 | 0 | 0.000242288 | n/a | 5.50661e-7 | dry-run 116, unset 5 | 56 | 50 |
| Lamarck | 233 | 0 | 0 | 197.61 | 20 | 19 | 0 | 0 | 211 | 0.000112575 | n/a | 5.94642e-7 | dry-run 222, unset 11 | 2 | 1 |
| Ockham | 105 | 0 | 1 | 84.99 | 19 | 18 | 0 | 0 | 84 | 0.0000401172 | n/a | 5.44925e-7 | dry-run 100, unset 5 | 1 | 1 |
| discovery | 124 | 0 | 0 | 101.50 | 5 | 4 | 1 | 50 | 0 | 0.0000176973 | n/a | 4.81091e-7 | dry-run 114, unset 10 | 68 | 1 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 116 | 99 | 0 | 15.63 |  |
| actualsValidation | 111 | 49 | 0 | 8.62 |  |
| fxDaily | 123 | 0 | 0 | 6.65 |  |
| quality | 115 | 18 | 1 | 104.90 | none 26 |
| snapshot | 124 | 0 | 0 | 32.01 | none 63, samples 2, skipped 59 |
| validation | 131 | 0 | 2 | 694.08 |  |

## other

Coverage: 3212 rows, 2026-11-27T16:56:36.000Z → 2026-12-25T00:33:20.000Z, 27.3 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 75 | 1 | 0 | 113.78 | 18 | 5 | 0 | 0 | 0 | 0.000013837 | n/a | 7.36861e-8 | unset 75 | 56 | 13 |
| learn | 481 | 0 | 1 | 614.35 | 44 | 0 | 0 | 0 | 427 | 0 | 0 | 0 | unset 481 | 9 | 44 |
| sampler | 702 | 277 | 1 | 1199.23 | 458 | 65 | 0 | 0 | 11 | 1.15039e-7 | 0 | 1.61023e-10 | unset 702 | 43 | 393 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 10 | 3 | 0 | 656.08 |  |
| easy | 838 | 9 | 0 | 1238.99 |  |
| industry | 86 | 8 | 0 | 49.26 |  |
| location | 70 | 13 | 0 | 36.98 |  |
| scorer | 869 | 614 | 2 | 641.26 |  |
| worldUncertaintyIndex | 81 | 0 | 0 | 0.37 |  |

## rocket

Coverage: 4977 rows, 2026-11-27T17:02:08.000Z → 2026-12-25T01:05:31.000Z, 27.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1235 | 0 | 4 | 1787.96 | 34 | 0 | 0 | 0 | 1168 | 0 | n/a | 0 | dry-run 1180, fallback-no-table 1, unset 54 | 28 | 34 |
| sampler | 3188 | 102 | 14 | 4039.93 | 3049 | 289 | 0 | 0 | 35 | 0.0000371268 | 0 | 1.52629e-8 | dry-run 3001, fallback-no-table 2, unset 185 | 87 | 2760 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 554 | 3 | 2 | 648.01 | none 3, samples 533 |

## sloth

Coverage: 8537 rows, 2026-11-27T17:03:58.000Z → 2026-12-25T02:51:44.000Z, 27.4 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 216 | 0 | 0 | 117.35 | 0 | 0 | 0 | 0 | 179 | 0 | n/a | 0 | dry-run 15, fallback-ineligible 100, follow 91, unset 10 | 37 | 0 |
| Forests | 2045 | 78 | 5 | 1712.80 | 704 | 669 | 0 | 0 | 1252 | 0.0145136 | 0 | 0.00000888639 | dry-run 58, fallback-ineligible 467, follow 1451, unset 69 | 6 | 35 |
| IntelligentDesign | 247 | 0 | 1 | 538.17 | 83 | 36 | 0 | 0 | 0 | 0.0000912625 | n/a | 1.85146e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 111, unset 10 | 163 | 47 |
| Lamarck | 425 | 0 | 0 | 368.15 | 27 | 27 | 0 | 0 | 391 | 0.000231822 | 0 | 5.23859e-7 | dry-run 34, fallback-ineligible 190, follow 172, unset 29 | 7 | 0 |
| Ockham | 388 | 0 | 2 | 325.00 | 123 | 111 | 0 | 0 | 262 | 0.000343027 | n/a | 9.65499e-7 | dry-run 14, fallback-ineligible 106, follow 253, unset 15 | 1 | 12 |
| discovery | 245 | 0 | 0 | 200.85 | 7 | 7 | 6 | 90 | 0 | 0.00000693596 | n/a | 1.05957e-7 | dry-run 12, fallback-ineligible 113, follow 105, unset 15 | 142 | 0 |
| discoveryReplay | 90 | 0 | 0 | 11.11 | 5 | 5 | 5 | 1 | 0 | 0.00000448479 | n/a | 0.00000111169 | dry-run 14, fallback-ineligible 55, follow 11, unset 10 | 79 | 0 |
| sampler | 770 | 18 | 4 | 1043.47 | 706 | 14 | 0 | 0 | 25 | 0.00000540676 | n/a | 1.37504e-8 | dry-run 67, fallback-ineligible 558, follow 75, unset 70 | 34 | 692 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 305 | 0 | 2 | 59.59 |  |
| exchange | 259 | 0 | 1 | 87.98 |  |
| fx | 266 | 0 | 0 | 89.89 |  |
| industry | 280 | 0 | 0 | 178.78 |  |
| location | 305 | 1 | 1 | 197.79 |  |
| team | 818 | 2 | 4 | 952.49 | none 15, samples 768 |
| team-ID | 261 | 0 | 0 | 184.62 |  |
| team-backprop | 271 | 0 | 0 | 47.23 |  |
| team-discovery | 264 | 0 | 0 | 105.17 | none 155 |
| team-forests | 281 | 0 | 0 | 1.18 |  |
| team-lamarck | 251 | 4 | 1 | 197.57 |  |
| team-ockham | 272 | 0 | 0 | 1.16 |  |
| team-terminal | 278 | 0 | 0 | 17.16 | samples 229 |
