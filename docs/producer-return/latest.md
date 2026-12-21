# Producer return (producer-return-v1)

Generated: 2026-12-21T09:33:54.000Z | GRQ version: 1.2.202 | Window: 28 days | Half-life: 7 days

Coverage: 15683 rows, 2026-11-27T16:56:36.000Z → 2026-12-21T08:45:14.000Z, 23.7 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 7.80 | 0.461781 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-21T07:52:44.000Z | 3147 | 0.07 | 0.993067 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 9 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 4 |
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
| Forests | 4 | 40 | 101 |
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

Follow: eligible: 23.40890046296296 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 23.546469907407406 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 23.653657407407408 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 10 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 11 | 0 | 4840.34 | 0 |

Follow share in the after-window: 1602 of 1741 producer runs (92.0%)

## elephant

Coverage: 1597 rows, 2026-11-27T17:45:00.000Z → 2026-12-21T03:33:49.000Z, 23.4 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 124 | 0 | 0 | 73.87 | 0 | 0 | 0 | 87 | 0 | 0 | 0 | dry-run 121, unset 3 | 37 | 0 |
| Forests | 319 | 1 | 1 | 279.21 | 104 | 0 | 0 | 211 | 0.00255496 | 0.0000144038 | 0.0000106733 | dry-run 307, unset 12 | 2 | 4 |
| IntelligentDesign | 105 | 0 | 1 | 242.70 | 61 | 0 | 0 | 0 | 0.000242288 | 3.33888e-7 | 8.03668e-7 | dry-run 100, unset 5 | 43 | 47 |
| Lamarck | 207 | 0 | 0 | 175.58 | 19 | 0 | 0 | 186 | 0.000110766 | 8.14298e-7 | 6.83916e-7 | dry-run 196, unset 11 | 2 | 1 |
| Ockham | 89 | 0 | 0 | 71.64 | 12 | 0 | 0 | 76 | 0.0000311679 | 6.00165e-7 | 4.78108e-7 | dry-run 84, unset 5 | 1 | 1 |
| discovery | 103 | 0 | 0 | 84.02 | 0 | 0 | 36 | 0 | 0 | 0 | 0 | dry-run 93, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 103 | 99 | 0 | 12.64 |  |
| actualsValidation | 100 | 49 | 0 | 7.18 |  |
| fxDaily | 114 | 0 | 0 | 5.68 |  |
| quality | 105 | 13 | 1 | 87.38 | none 24 |
| snapshot | 113 | 0 | 0 | 26.65 | none 63, skipped 50 |
| validation | 115 | 0 | 1 | 593.59 |  |

## other

Coverage: 2580 rows, 2026-11-27T16:56:36.000Z → 2026-12-21T03:53:12.000Z, 23.5 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 63 | 0 | 0 | 95.11 | 17 | 0 | 0 | 0 | 0.000013837 | 0 | 1.21077e-7 | unset 63 | 46 | 12 |
| learn | 422 | 0 | 1 | 522.77 | 42 | 0 | 0 | 370 | 0 | 0 | 0 | unset 422 | 9 | 42 |
| sampler | 438 | 95 | 1 | 1023.34 | 382 | 0 | 0 | 10 | 0 | 0 | 0 | unset 438 | 37 | 382 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 7 | 1 | 0 | 545.98 |  |
| easy | 717 | 9 | 0 | 1068.08 |  |
| industry | 71 | 0 | 0 | 44.80 |  |
| location | 53 | 0 | 0 | 34.28 |  |
| scorer | 746 | 585 | 1 | 550.42 |  |
| worldUncertaintyIndex | 63 | 0 | 0 | 0.28 |  |

## rocket

Coverage: 4270 rows, 2026-11-27T17:02:08.000Z → 2026-12-21T06:09:03.000Z, 23.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1068 | 0 | 3 | 1556.00 | 30 | 0 | 0 | 1010 | 0 | 0 | 0 | dry-run 1013, fallback-no-table 1, unset 54 | 24 | 30 |
| sampler | 2726 | 102 | 9 | 3476.68 | 2594 | 0 | 0 | 33 | 0 | 0 | 0 | dry-run 2539, fallback-no-table 2, unset 185 | 87 | 2594 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 476 | 3 | 1 | 556.99 | none 2, samples 457 |

## sloth

Coverage: 7236 rows, 2026-11-27T17:03:58.000Z → 2026-12-21T08:45:14.000Z, 23.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 191 | 0 | 0 | 105.07 | 0 | 0 | 0 | 156 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 66, unset 10 | 35 | 0 |
| Forests | 1630 | 0 | 2 | 1418.73 | 599 | 0 | 0 | 1023 | 0.0136875 | 0.000011725 | 0.0000104316 | dry-run 58, fallback-ineligible 467, follow 1036, unset 69 | 6 | 33 |
| IntelligentDesign | 210 | 0 | 1 | 455.45 | 72 | 0 | 0 | 0 | 0.0000742467 | 2.0071e-7 | 1.73241e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 74, unset 10 | 137 | 44 |
| Lamarck | 381 | 0 | 0 | 331.62 | 26 | 0 | 0 | 348 | 0.000229436 | 5.02778e-7 | 6.47999e-7 | dry-run 34, fallback-ineligible 190, follow 128, unset 29 | 7 | 0 |
| Ockham | 307 | 0 | 2 | 256.41 | 87 | 0 | 0 | 217 | 0.000291157 | 9.63673e-7 | 0.00000108096 | dry-run 14, fallback-ineligible 106, follow 172, unset 15 | 1 | 4 |
| discovery | 216 | 0 | 0 | 176.66 | 0 | 0 | 76 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 76, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 744 | 18 | 4 | 1010.97 | 680 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 49, unset 70 | 34 | 680 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 256 | 0 | 0 | 50.43 |  |
| exchange | 219 | 0 | 1 | 70.73 |  |
| fx | 224 | 0 | 0 | 78.02 |  |
| industry | 236 | 0 | 0 | 150.40 |  |
| location | 264 | 1 | 1 | 171.18 |  |
| team | 700 | 2 | 2 | 814.89 | none 9, samples 660 |
| team-ID | 224 | 0 | 0 | 157.34 |  |
| team-backprop | 222 | 0 | 0 | 37.75 |  |
| team-discovery | 223 | 0 | 0 | 88.07 | none 114 |
| team-forests | 236 | 0 | 0 | 0.98 |  |
| team-lamarck | 218 | 4 | 0 | 170.66 |  |
| team-ockham | 214 | 0 | 0 | 0.88 |  |
| team-terminal | 241 | 0 | 0 | 15.15 | samples 201 |
