# Producer return (producer-return-v1)

Generated: 2026-12-17T16:10:30.000Z | GRQ version: 1.2.194 | Window: 28 days | Half-life: 7 days

Coverage: 13047 rows, 2026-11-27T16:56:36.000Z → 2026-12-17T14:56:06.000Z, 19.9 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 4.08 | 0.667742 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-17T14:56:06.000Z | 1576 | 0.05 | 0.994897 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 10 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 57 |
| Ockham | 1 | 10 | 6 |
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
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 12 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 103 |
| Ockham | 1 | 10 | 14 |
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

Follow: eligible: 19.601134259259258 days of ledger coverage, 14 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 19.912476851851853 days of ledger coverage, 14 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 19.861319444444444 days of ledger coverage, 14 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 6 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 7 | 0 | 3055.3 | 0 |

Follow share in the after-window: 941 of 1079 producer runs (87.2%)

## elephant

Coverage: 1329 rows, 2026-11-27T17:45:00.000Z → 2026-12-17T08:10:38.000Z, 19.6 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 106 | 0 | 0 | 62.96 | 0 | 0 | 0 | 73 | 0 | 0 | 0 | dry-run 103, unset 3 | 33 | 0 |
| Forests | 263 | 1 | 1 | 230.38 | 74 | 0 | 0 | 185 | 0.00224251 | 0.000022353 | 0.0000109469 | dry-run 251, unset 12 | 2 | 2 |
| IntelligentDesign | 83 | 0 | 0 | 191.49 | 46 | 0 | 0 | 0 | 0.000237401 | 6.64901e-7 | 0.00000119018 | dry-run 78, unset 5 | 37 | 35 |
| Lamarck | 169 | 0 | 0 | 144.01 | 16 | 0 | 0 | 151 | 0.0000912925 | 0.00000101832 | 6.701e-7 | dry-run 158, unset 11 | 2 | 1 |
| Ockham | 73 | 0 | 0 | 58.24 | 6 | 0 | 0 | 66 | 0.0000181708 | 2.14554e-8 | 2.92478e-7 | dry-run 68, unset 5 | 1 | 1 |
| discovery | 85 | 0 | 0 | 80.00 | 0 | 0 | 18 | 0 | 0 | 0 | 0 | dry-run 75, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 87 | 87 | 0 | 10.07 |  |
| actualsValidation | 89 | 49 | 0 | 5.82 |  |
| fxDaily | 92 | 0 | 0 | 4.72 |  |
| quality | 92 | 13 | 1 | 78.62 | none 20 |
| snapshot | 90 | 0 | 0 | 21.91 | none 63, skipped 27 |
| validation | 100 | 0 | 1 | 515.62 |  |

## other

Coverage: 2194 rows, 2026-11-27T16:56:36.000Z → 2026-12-17T10:44:11.000Z, 19.7 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 55 | 0 | 0 | 84.70 | 16 | 0 | 0 | 0 | 0.000013837 | 0 | 1.57668e-7 | unset 55 | 39 | 11 |
| learn | 360 | 0 | 1 | 441.93 | 34 | 0 | 0 | 316 | 0 | 0 | 0 | unset 360 | 9 | 34 |
| sampler | 380 | 89 | 1 | 873.32 | 330 | 0 | 0 | 8 | 0 | 0 | 0 | unset 380 | 34 | 330 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 5 | 1 | 0 | 437.31 |  |
| easy | 597 | 9 | 0 | 895.47 |  |
| industry | 66 | 0 | 0 | 41.74 |  |
| location | 48 | 0 | 0 | 31.04 |  |
| scorer | 625 | 579 | 1 | 462.22 |  |
| worldUncertaintyIndex | 58 | 0 | 0 | 0.26 |  |

## rocket

Coverage: 3572 rows, 2026-11-27T17:02:08.000Z → 2026-12-17T14:56:06.000Z, 19.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 880 | 0 | 1 | 1286.84 | 27 | 0 | 0 | 827 | 0 | 0 | 0 | dry-run 825, fallback-no-table 1, unset 54 | 24 | 27 |
| sampler | 2293 | 102 | 7 | 2939.61 | 2169 | 0 | 0 | 28 | 0 | 0 | 0 | dry-run 2106, fallback-no-table 2, unset 185 | 86 | 2169 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 399 | 3 | 1 | 467.49 | none 2, samples 380 |

## sloth

Coverage: 5952 rows, 2026-11-27T17:03:58.000Z → 2026-12-17T13:44:16.000Z, 19.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 157 | 0 | 0 | 85.41 | 0 | 0 | 0 | 127 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 32, unset 10 | 30 | 0 |
| Forests | 1191 | 0 | 0 | 1046.47 | 374 | 0 | 0 | 811 | 0.0119716 | 0.0000187967 | 0.0000125376 | dry-run 58, fallback-ineligible 467, follow 597, unset 69 | 6 | 17 |
| IntelligentDesign | 185 | 0 | 1 | 396.42 | 61 | 0 | 0 | 0 | 0.0000608025 | 1.80693e-7 | 1.56392e-7 | dry-run 13, fallback-ineligible 112, follow 50, unset 10 | 123 | 36 |
| Lamarck | 329 | 0 | 0 | 288.69 | 25 | 0 | 0 | 297 | 0.000225586 | 9.04879e-7 | 7.90024e-7 | dry-run 34, fallback-ineligible 190, follow 76, unset 29 | 7 | 0 |
| Ockham | 243 | 0 | 1 | 201.71 | 58 | 0 | 0 | 183 | 0.000212532 | 4.64688e-7 | 9.89075e-7 | dry-run 14, fallback-ineligible 106, follow 108, unset 15 | 1 | 4 |
| discovery | 186 | 0 | 0 | 170.14 | 0 | 0 | 46 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 46, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 726 | 18 | 4 | 988.47 | 662 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 31, unset 70 | 34 | 662 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 208 | 0 | 0 | 41.36 |  |
| exchange | 184 | 0 | 1 | 53.28 |  |
| fx | 193 | 0 | 0 | 68.89 |  |
| industry | 191 | 0 | 0 | 121.84 |  |
| location | 216 | 1 | 1 | 139.99 |  |
| team | 586 | 2 | 2 | 685.12 | none 7, samples 551 |
| team-ID | 180 | 0 | 0 | 125.51 |  |
| team-backprop | 181 | 0 | 0 | 29.75 |  |
| team-discovery | 179 | 0 | 0 | 70.14 | none 70 |
| team-forests | 196 | 0 | 0 | 0.81 |  |
| team-lamarck | 181 | 4 | 0 | 140.60 |  |
| team-ockham | 167 | 0 | 0 | 0.68 |  |
| team-terminal | 193 | 0 | 0 | 12.26 | samples 159 |
