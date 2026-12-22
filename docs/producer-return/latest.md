# Producer return (producer-return-v1)

Generated: 2026-12-22T06:04:41.000Z | GRQ version: 1.2.208 | Window: 28 days | Half-life: 7 days

Coverage: 16433 rows, 2026-11-27T16:56:36.000Z → 2026-12-22T05:20:28.000Z, 24.5 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 8.66 | 0.424306 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-22T02:52:11.000Z | 3632 | 0.13 | 0.98685 |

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

Derived: derived from decayed return: 2 competing producers share 70 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 35 |
| sampler | 5 | 50 | 35 |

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
| Lamarck | 2 | 20 | 12 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 100 |
| Ockham | 1 | 10 | 16 |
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

Follow: eligible: 24.214583333333334 days of ledger coverage, 19 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 24.454212962962963 days of ledger coverage, 19 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 24.415208333333332 days of ledger coverage, 19 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 11 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 12 | 0 | 5201.18 | 0 |

Follow share in the after-window: 1738 of 1877 producer runs (92.6%)

## elephant

Coverage: 1635 rows, 2026-11-27T17:45:00.000Z → 2026-12-21T22:54:00.000Z, 24.2 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 126 | 0 | 0 | 74.60 | 0 | 0 | 0 | 89 | 0 | 0 | 0 | dry-run 123, unset 3 | 37 | 0 |
| Forests | 328 | 1 | 1 | 286.91 | 112 | 0 | 0 | 212 | 0.0026288 | 0.0000140527 | 0.0000107778 | dry-run 316, unset 12 | 2 | 4 |
| IntelligentDesign | 109 | 0 | 1 | 252.47 | 61 | 0 | 0 | 0 | 0.000242288 | 3.00532e-7 | 7.37355e-7 | dry-run 104, unset 5 | 47 | 47 |
| Lamarck | 209 | 0 | 0 | 177.22 | 19 | 0 | 0 | 188 | 0.000110766 | 7.93442e-7 | 6.79416e-7 | dry-run 198, unset 11 | 2 | 1 |
| Ockham | 92 | 0 | 0 | 74.20 | 14 | 0 | 0 | 77 | 0.0000361716 | 7.41708e-7 | 5.64951e-7 | dry-run 87, unset 5 | 1 | 1 |
| discovery | 109 | 0 | 0 | 86.54 | 0 | 0 | 42 | 0 | 0 | 0 | 0 | dry-run 99, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 104 | 99 | 0 | 12.78 |  |
| actualsValidation | 104 | 49 | 0 | 7.76 |  |
| fxDaily | 114 | 0 | 0 | 5.68 |  |
| quality | 106 | 14 | 1 | 90.83 | none 24 |
| snapshot | 115 | 0 | 0 | 26.99 | none 63, skipped 52 |
| validation | 119 | 0 | 1 | 617.00 |  |

## other

Coverage: 2872 rows, 2026-11-27T16:56:36.000Z → 2026-12-22T05:20:28.000Z, 24.5 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 69 | 0 | 0 | 102.87 | 17 | 0 | 0 | 0 | 0.000013837 | 0 | 1.02315e-7 | unset 69 | 52 | 12 |
| learn | 441 | 0 | 1 | 546.81 | 43 | 0 | 0 | 388 | 0 | 0 | 0 | unset 441 | 9 | 43 |
| sampler | 606 | 261 | 1 | 1040.67 | 383 | 0 | 0 | 11 | 0 | 0 | 0 | unset 606 | 37 | 383 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 7 | 1 | 0 | 545.98 |  |
| easy | 741 | 9 | 0 | 1101.71 |  |
| industry | 78 | 7 | 0 | 44.86 |  |
| location | 65 | 12 | 0 | 34.36 |  |
| scorer | 791 | 605 | 2 | 574.81 |  |
| worldUncertaintyIndex | 74 | 0 | 0 | 0.32 |  |

## rocket

Coverage: 4425 rows, 2026-11-27T17:02:08.000Z → 2026-12-22T03:56:12.000Z, 24.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1103 | 0 | 3 | 1605.67 | 31 | 0 | 0 | 1044 | 0 | 0 | 0 | dry-run 1048, fallback-no-table 1, unset 54 | 24 | 31 |
| sampler | 2825 | 102 | 11 | 3597.47 | 2690 | 0 | 0 | 34 | 0 | 0 | 0 | dry-run 2638, fallback-no-table 2, unset 185 | 87 | 2690 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 497 | 3 | 1 | 581.61 | none 2, samples 478 |

## sloth

Coverage: 7501 rows, 2026-11-27T17:03:58.000Z → 2026-12-22T03:01:52.000Z, 24.4 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 195 | 0 | 0 | 106.26 | 0 | 0 | 0 | 160 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 70, unset 10 | 35 | 0 |
| Forests | 1715 | 0 | 4 | 1489.71 | 636 | 0 | 0 | 1069 | 0.0141287 | 0.0000112468 | 0.0000102274 | dry-run 58, fallback-ineligible 467, follow 1121, unset 69 | 6 | 33 |
| IntelligentDesign | 214 | 0 | 1 | 465.93 | 72 | 0 | 0 | 0 | 0.0000742467 | 1.8662e-7 | 1.67876e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 78, unset 10 | 141 | 44 |
| Lamarck | 391 | 0 | 0 | 339.73 | 26 | 0 | 0 | 358 | 0.000229436 | 4.59951e-7 | 6.17022e-7 | dry-run 34, fallback-ineligible 190, follow 138, unset 29 | 7 | 0 |
| Ockham | 327 | 0 | 2 | 273.37 | 96 | 0 | 0 | 228 | 0.000319207 | 0.00000105838 | 0.00000112812 | dry-run 14, fallback-ineligible 106, follow 192, unset 15 | 1 | 4 |
| discovery | 223 | 0 | 0 | 177.86 | 0 | 0 | 83 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 83, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 750 | 18 | 4 | 1018.40 | 686 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 55, unset 70 | 34 | 686 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 266 | 0 | 0 | 52.28 |  |
| exchange | 226 | 0 | 1 | 74.25 |  |
| fx | 233 | 0 | 0 | 80.01 |  |
| industry | 246 | 0 | 0 | 156.94 |  |
| location | 268 | 1 | 1 | 173.75 |  |
| team | 730 | 2 | 2 | 850.39 | none 10, samples 689 |
| team-ID | 231 | 0 | 0 | 162.55 |  |
| team-backprop | 229 | 0 | 0 | 39.09 |  |
| team-discovery | 228 | 0 | 0 | 90.17 | none 119 |
| team-forests | 244 | 0 | 0 | 1.03 |  |
| team-lamarck | 229 | 4 | 1 | 179.75 |  |
| team-ockham | 228 | 0 | 0 | 0.96 |  |
| team-terminal | 248 | 0 | 0 | 15.60 | samples 208 |
