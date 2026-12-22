# Producer return (producer-return-v1)

Generated: 2026-12-22T19:07:34.000Z | GRQ version: 1.2.219 | Window: 28 days | Half-life: 7 days

Coverage: 16868 rows, 2026-11-27T16:56:36.000Z → 2026-12-22T18:00:56.000Z, 25.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 9.20 | 0.402068 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-22T18:00:56.000Z | 3918 | 0.05 | 0.995428 |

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

Follow: eligible: 24.917719907407406 days of ledger coverage, 19 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 25.03738425925926 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 25.039560185185184 days of ledger coverage, 19 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 11 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 12 | 0 | 5502.22 | 0 |

Follow share in the after-window: 1855 of 1994 producer runs (93.0%)

## elephant

Coverage: 1683 rows, 2026-11-27T17:45:00.000Z → 2026-12-22T15:46:31.000Z, 24.9 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 129 | 0 | 0 | 76.42 | 0 | 0 | 0 | 0 | 92 | 0 | 0 | 0 | dry-run 126, unset 3 | 37 | 0 |
| Forests | 338 | 1 | 1 | 295.68 | 117 | 113 | 0 | 0 | 217 | 0.00265181 | 0.0000131779 | 0.0000105086 | dry-run 326, unset 12 | 2 | 4 |
| IntelligentDesign | 109 | 0 | 1 | 252.47 | 61 | 14 | 0 | 0 | 0 | 0.000242288 | 3.00532e-7 | 7.21622e-7 | dry-run 104, unset 5 | 47 | 47 |
| Lamarck | 217 | 0 | 0 | 183.86 | 20 | 19 | 0 | 0 | 195 | 0.000112575 | 7.44269e-7 | 6.59939e-7 | dry-run 206, unset 11 | 2 | 1 |
| Ockham | 94 | 0 | 1 | 75.38 | 14 | 13 | 0 | 0 | 78 | 0.0000361716 | 7.07596e-7 | 5.56244e-7 | dry-run 89, unset 5 | 1 | 1 |
| discovery | 116 | 0 | 0 | 88.48 | 0 | 0 | 0 | 49 | 0 | 0 | 0 | 0 | dry-run 106, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 108 | 99 | 0 | 13.55 |  |
| actualsValidation | 105 | 49 | 0 | 7.91 |  |
| fxDaily | 116 | 0 | 0 | 5.93 |  |
| quality | 108 | 15 | 1 | 93.75 | none 25 |
| snapshot | 120 | 0 | 0 | 28.86 | none 63, skipped 57 |
| validation | 123 | 0 | 2 | 636.80 |  |

## other

Coverage: 2944 rows, 2026-11-27T16:56:36.000Z → 2026-12-22T15:00:14.000Z, 24.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 71 | 1 | 0 | 105.34 | 17 | 5 | 0 | 0 | 0 | 0.000013837 | 0 | 9.54222e-8 | unset 71 | 53 | 12 |
| learn | 447 | 0 | 1 | 554.45 | 43 | 0 | 0 | 0 | 394 | 0 | 0 | 0 | unset 447 | 9 | 43 |
| sampler | 630 | 276 | 1 | 1062.33 | 391 | 2 | 0 | 0 | 11 | 0 | 0 | 0 | unset 630 | 38 | 389 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 8 | 2 | 0 | 590.10 |  |
| easy | 765 | 9 | 0 | 1136.36 |  |
| industry | 79 | 8 | 0 | 44.86 |  |
| location | 67 | 13 | 0 | 35.02 |  |
| scorer | 801 | 605 | 2 | 583.06 |  |
| worldUncertaintyIndex | 76 | 0 | 0 | 0.33 |  |

## rocket

Coverage: 4541 rows, 2026-11-27T17:02:08.000Z → 2026-12-22T17:55:58.000Z, 25.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1134 | 0 | 3 | 1650.16 | 32 | 0 | 0 | 0 | 1074 | 0 | 0 | 0 | dry-run 1079, fallback-no-table 1, unset 54 | 24 | 32 |
| sampler | 2903 | 102 | 12 | 3693.56 | 2767 | 27 | 0 | 0 | 34 | 0.000008529 | 6.45151e-9 | 3.74337e-9 | dry-run 2716, fallback-no-table 2, unset 185 | 87 | 2740 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 504 | 3 | 1 | 590.12 | none 2, samples 485 |

## sloth

Coverage: 7700 rows, 2026-11-27T17:03:58.000Z → 2026-12-22T18:00:56.000Z, 25.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 200 | 0 | 0 | 108.57 | 0 | 0 | 0 | 0 | 165 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 75, unset 10 | 35 | 0 |
| Forests | 1786 | 0 | 4 | 1550.65 | 685 | 651 | 0 | 0 | 1091 | 0.0144015 | 0.0000107773 | 0.00000996717 | dry-run 58, fallback-ineligible 467, follow 1192, unset 69 | 6 | 34 |
| IntelligentDesign | 221 | 0 | 1 | 481.52 | 74 | 30 | 0 | 0 | 0 | 0.0000774337 | 1.88296e-7 | 1.70403e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 85, unset 10 | 146 | 44 |
| Lamarck | 398 | 0 | 0 | 345.72 | 26 | 26 | 0 | 0 | 365 | 0.000229436 | 4.32685e-7 | 5.93989e-7 | dry-run 34, fallback-ineligible 190, follow 145, unset 29 | 7 | 0 |
| Ockham | 343 | 0 | 2 | 287.20 | 103 | 98 | 0 | 0 | 237 | 0.000333268 | 0.00000105415 | 0.000001118 | dry-run 14, fallback-ineligible 106, follow 208, unset 15 | 1 | 5 |
| discovery | 227 | 0 | 0 | 178.69 | 0 | 0 | 0 | 87 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 87, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 757 | 18 | 4 | 1027.23 | 693 | 2 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 62, unset 70 | 34 | 691 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 270 | 0 | 0 | 52.98 |  |
| exchange | 231 | 0 | 1 | 76.29 |  |
| fx | 236 | 0 | 0 | 80.96 |  |
| industry | 253 | 0 | 0 | 161.60 |  |
| location | 273 | 1 | 1 | 177.02 |  |
| team | 741 | 2 | 3 | 863.07 | none 11, samples 698 |
| team-ID | 235 | 0 | 0 | 165.42 |  |
| team-backprop | 242 | 0 | 0 | 41.42 |  |
| team-discovery | 231 | 0 | 0 | 91.29 | none 122 |
| team-forests | 252 | 0 | 0 | 1.06 |  |
| team-lamarck | 234 | 4 | 1 | 183.81 |  |
| team-ockham | 238 | 0 | 0 | 1.00 |  |
| team-terminal | 252 | 0 | 0 | 15.78 | samples 211 |
