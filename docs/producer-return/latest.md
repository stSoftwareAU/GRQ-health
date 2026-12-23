# Producer return (producer-return-v1)

Generated: 2026-12-23T01:14:27.000Z | GRQ version: 1.2.229 | Window: 28 days | Half-life: 7 days

Coverage: 17019 rows, 2026-11-27T16:56:36.000Z → 2026-12-23T00:24:43.000Z, 25.3 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 9.46 | 0.392051 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-22T23:54:34.000Z | 4001 | 0.06 | 0.994522 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 8 |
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

Follow: eligible: 25.250069444444446 days of ledger coverage, 20 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 25.28641203703704 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 25.30607638888889 days of ledger coverage, 20 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 12 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 13 | 0 | 5599.86 | 0 |

Follow share in the after-window: 1889 of 2028 producer runs (93.1%)

## elephant

Coverage: 1697 rows, 2026-11-27T17:45:00.000Z → 2026-12-22T23:45:06.000Z, 25.3 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 129 | 0 | 0 | 76.42 | 0 | 0 | 0 | 0 | 92 | 0 | 0 | 0 | dry-run 126, unset 3 | 37 | 0 |
| Forests | 339 | 1 | 1 | 296.50 | 117 | 113 | 0 | 0 | 218 | 0.00265181 | 0.0000130837 | 0.0000105015 | dry-run 327, unset 12 | 2 | 4 |
| IntelligentDesign | 110 | 0 | 1 | 255.17 | 62 | 14 | 0 | 0 | 0 | 0.000242288 | 2.92467e-7 | 7.03563e-7 | dry-run 105, unset 5 | 47 | 48 |
| Lamarck | 218 | 0 | 0 | 184.72 | 20 | 19 | 0 | 0 | 196 | 0.000112575 | 7.35303e-7 | 6.56285e-7 | dry-run 207, unset 11 | 2 | 1 |
| Ockham | 96 | 0 | 1 | 77.10 | 14 | 13 | 0 | 0 | 80 | 0.0000361716 | 6.6308e-7 | 5.37912e-7 | dry-run 91, unset 5 | 1 | 1 |
| discovery | 116 | 0 | 0 | 88.48 | 0 | 0 | 0 | 49 | 0 | 0 | 0 | 0 | dry-run 106, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 109 | 99 | 0 | 13.66 |  |
| actualsValidation | 107 | 49 | 0 | 8.37 |  |
| fxDaily | 117 | 0 | 0 | 5.94 |  |
| quality | 110 | 17 | 1 | 99.84 | none 25 |
| snapshot | 121 | 0 | 0 | 29.22 | none 63, skipped 58 |
| validation | 125 | 0 | 2 | 651.02 |  |

## other

Coverage: 2972 rows, 2026-11-27T16:56:36.000Z → 2026-12-22T22:50:07.000Z, 25.2 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 71 | 1 | 0 | 105.34 | 17 | 5 | 0 | 0 | 0 | 0.000013837 | 0 | 9.43561e-8 | unset 71 | 53 | 12 |
| learn | 452 | 0 | 1 | 563.47 | 43 | 0 | 0 | 0 | 399 | 0 | 0 | 0 | unset 452 | 9 | 43 |
| sampler | 635 | 276 | 1 | 1070.00 | 395 | 6 | 0 | 0 | 11 | 0 | 0 | 0 | unset 635 | 39 | 389 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 8 | 2 | 0 | 590.10 |  |
| easy | 771 | 9 | 0 | 1144.75 |  |
| industry | 80 | 8 | 0 | 45.44 |  |
| location | 67 | 13 | 0 | 35.02 |  |
| scorer | 810 | 612 | 2 | 591.08 |  |
| worldUncertaintyIndex | 78 | 0 | 0 | 0.35 |  |

## rocket

Coverage: 4582 rows, 2026-11-27T17:02:08.000Z → 2026-12-22T23:54:34.000Z, 25.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1146 | 0 | 3 | 1667.24 | 33 | 0 | 0 | 0 | 1085 | 0 | 0 | 0 | dry-run 1091, fallback-no-table 1, unset 54 | 24 | 33 |
| sampler | 2925 | 102 | 12 | 3720.85 | 2788 | 47 | 0 | 0 | 35 | 0.00000866161 | 6.41929e-9 | 3.79455e-9 | dry-run 2738, fallback-no-table 2, unset 185 | 87 | 2741 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 511 | 3 | 1 | 598.24 | none 2, samples 492 |

## sloth

Coverage: 7768 rows, 2026-11-27T17:03:58.000Z → 2026-12-23T00:24:43.000Z, 25.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 202 | 0 | 0 | 109.51 | 0 | 0 | 0 | 0 | 167 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 77, unset 10 | 35 | 0 |
| Forests | 1803 | 0 | 4 | 1564.86 | 695 | 660 | 0 | 0 | 1098 | 0.0144399 | 0.0000106488 | 0.00000989293 | dry-run 58, fallback-ineligible 467, follow 1209, unset 69 | 6 | 35 |
| IntelligentDesign | 224 | 0 | 1 | 487.48 | 77 | 33 | 0 | 0 | 0 | 0.0000830298 | 2.14496e-7 | 1.86171e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 88, unset 10 | 146 | 44 |
| Lamarck | 401 | 0 | 0 | 348.31 | 26 | 26 | 0 | 0 | 368 | 0.000229436 | 4.21889e-7 | 5.84349e-7 | dry-run 34, fallback-ineligible 190, follow 148, unset 29 | 7 | 0 |
| Ockham | 349 | 0 | 2 | 292.44 | 108 | 103 | 0 | 0 | 238 | 0.000338974 | 0.00000105545 | 0.00000111634 | dry-run 14, fallback-ineligible 106, follow 214, unset 15 | 1 | 5 |
| discovery | 229 | 0 | 0 | 179.04 | 0 | 0 | 0 | 89 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 89, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 758 | 18 | 4 | 1028.41 | 694 | 3 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 63, unset 70 | 34 | 691 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 271 | 0 | 0 | 53.19 |  |
| exchange | 232 | 0 | 1 | 76.44 |  |
| fx | 242 | 0 | 0 | 83.03 |  |
| industry | 257 | 0 | 0 | 164.31 |  |
| location | 278 | 1 | 1 | 180.30 |  |
| team | 748 | 2 | 3 | 871.13 | none 11, samples 705 |
| team-ID | 235 | 0 | 0 | 165.42 |  |
| team-backprop | 245 | 0 | 0 | 41.82 |  |
| team-discovery | 232 | 0 | 0 | 91.75 | none 123 |
| team-forests | 255 | 0 | 0 | 1.08 |  |
| team-lamarck | 236 | 4 | 1 | 185.38 |  |
| team-ockham | 239 | 0 | 0 | 1.01 |  |
| team-terminal | 252 | 0 | 0 | 15.78 | samples 211 |
