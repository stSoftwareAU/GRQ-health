# Producer return (producer-return-v1)

Generated: 2026-12-21T16:36:44.000Z | GRQ version: 1.2.202 | Window: 28 days | Half-life: 7 days

Coverage: 15936 rows, 2026-11-27T16:56:36.000Z → 2026-12-21T15:11:24.000Z, 23.9 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 8.10 | 0.448547 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-21T15:11:24.000Z | 3314 | 0.06 | 0.994149 |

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
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 12 |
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

Follow: eligible: 23.776203703703704 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 23.92310185185185 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 23.904560185185186 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 10 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 11 | 0 | 4994.07 | 0 |

Follow share in the after-window: 1648 of 1787 producer runs (92.2%)

## elephant

Coverage: 1622 rows, 2026-11-27T17:45:00.000Z → 2026-12-21T12:22:44.000Z, 23.8 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 126 | 0 | 0 | 74.60 | 0 | 0 | 0 | 89 | 0 | 0 | 0 | dry-run 123, unset 3 | 37 | 0 |
| Forests | 325 | 1 | 1 | 284.29 | 109 | 0 | 0 | 212 | 0.00261529 | 0.0000142791 | 0.0000107651 | dry-run 313, unset 12 | 2 | 4 |
| IntelligentDesign | 109 | 0 | 1 | 252.47 | 61 | 0 | 0 | 0 | 0.000242288 | 3.00532e-7 | 7.49607e-7 | dry-run 104, unset 5 | 47 | 47 |
| Lamarck | 207 | 0 | 0 | 175.58 | 19 | 0 | 0 | 186 | 0.000110766 | 8.14298e-7 | 6.8604e-7 | dry-run 196, unset 11 | 2 | 1 |
| Ockham | 90 | 0 | 0 | 72.56 | 13 | 0 | 0 | 76 | 0.0000361269 | 7.92628e-7 | 5.79587e-7 | dry-run 85, unset 5 | 1 | 1 |
| discovery | 108 | 0 | 0 | 86.32 | 0 | 0 | 41 | 0 | 0 | 0 | 0 | dry-run 98, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 104 | 99 | 0 | 12.78 |  |
| actualsValidation | 104 | 49 | 0 | 7.76 |  |
| fxDaily | 114 | 0 | 0 | 5.68 |  |
| quality | 106 | 14 | 1 | 90.83 | none 24 |
| snapshot | 113 | 0 | 0 | 26.65 | none 63, skipped 50 |
| validation | 116 | 0 | 1 | 598.49 |  |

## other

Coverage: 2655 rows, 2026-11-27T16:56:36.000Z → 2026-12-21T12:30:27.000Z, 23.8 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 66 | 0 | 0 | 99.73 | 17 | 0 | 0 | 0 | 0.000013837 | 0 | 1.10151e-7 | unset 66 | 49 | 12 |
| learn | 429 | 0 | 1 | 531.29 | 42 | 0 | 0 | 377 | 0 | 0 | 0 | unset 429 | 9 | 42 |
| sampler | 473 | 129 | 1 | 1031.48 | 382 | 0 | 0 | 11 | 0 | 0 | 0 | unset 473 | 37 | 382 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 7 | 1 | 0 | 545.98 |  |
| easy | 729 | 9 | 0 | 1084.53 |  |
| industry | 73 | 2 | 0 | 44.83 |  |
| location | 55 | 2 | 0 | 34.30 |  |
| scorer | 755 | 585 | 1 | 558.72 |  |
| worldUncertaintyIndex | 68 | 0 | 0 | 0.31 |  |

## rocket

Coverage: 4336 rows, 2026-11-27T17:02:08.000Z → 2026-12-21T15:11:24.000Z, 23.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1083 | 0 | 3 | 1577.07 | 31 | 0 | 0 | 1024 | 0 | 0 | 0 | dry-run 1028, fallback-no-table 1, unset 54 | 24 | 31 |
| sampler | 2770 | 102 | 9 | 3531.35 | 2637 | 0 | 0 | 34 | 0 | 0 | 0 | dry-run 2583, fallback-no-table 2, unset 185 | 87 | 2637 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 483 | 3 | 1 | 565.16 | none 2, samples 464 |

## sloth

Coverage: 7323 rows, 2026-11-27T17:03:58.000Z → 2026-12-21T14:46:32.000Z, 23.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 192 | 0 | 0 | 105.36 | 0 | 0 | 0 | 157 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 67, unset 10 | 35 | 0 |
| Forests | 1660 | 0 | 3 | 1443.65 | 614 | 0 | 0 | 1037 | 0.0138438 | 0.0000115488 | 0.0000103619 | dry-run 58, fallback-ineligible 467, follow 1066, unset 69 | 6 | 33 |
| IntelligentDesign | 211 | 0 | 1 | 458.06 | 72 | 0 | 0 | 0 | 0.0000742467 | 1.97e-7 | 1.72044e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 75, unset 10 | 138 | 44 |
| Lamarck | 383 | 0 | 0 | 333.23 | 26 | 0 | 0 | 350 | 0.000229436 | 4.93653e-7 | 6.40872e-7 | dry-run 34, fallback-ineligible 190, follow 130, unset 29 | 7 | 0 |
| Ockham | 315 | 0 | 2 | 263.05 | 91 | 0 | 0 | 221 | 0.000314155 | 0.00000111016 | 0.00000116662 | dry-run 14, fallback-ineligible 106, follow 180, unset 15 | 1 | 4 |
| discovery | 219 | 0 | 0 | 177.14 | 0 | 0 | 79 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 79, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 745 | 18 | 4 | 1012.32 | 681 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 50, unset 70 | 34 | 681 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 260 | 0 | 0 | 51.20 |  |
| exchange | 220 | 0 | 1 | 71.31 |  |
| fx | 226 | 0 | 0 | 78.34 |  |
| industry | 237 | 0 | 0 | 151.04 |  |
| location | 266 | 1 | 1 | 172.46 |  |
| team | 711 | 2 | 2 | 827.80 | none 10, samples 670 |
| team-ID | 226 | 0 | 0 | 158.81 |  |
| team-backprop | 225 | 0 | 0 | 38.38 |  |
| team-discovery | 225 | 0 | 0 | 89.03 | none 116 |
| team-forests | 239 | 0 | 0 | 1.00 |  |
| team-lamarck | 221 | 4 | 0 | 173.04 |  |
| team-ockham | 218 | 0 | 0 | 0.90 |  |
| team-terminal | 244 | 0 | 0 | 15.33 | samples 204 |
