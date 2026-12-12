# Producer return (producer-return-v1)

Generated: 2026-12-12T05:27:39.000Z | GRQ version: 1.2.149 | Window: 28 days | Half-life: 7 days

Coverage: 9358 rows, 2026-11-27T16:56:36.000Z → 2026-12-12T04:19:34.000Z, 14.5 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-12T04:15:47.000Z | 5358 | 0.05 | 0.99507 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 17 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 49 |
| Ockham | 1 | 10 | 8 |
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
| Lamarck | 2 | 20 | 15 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 87 |
| Ockham | 1 | 10 | 26 |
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

Follow: eligible: 14.2534375 days of ledger coverage, 9 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 14.470439814814815 days of ledger coverage, 9 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 14.466539351851852 days of ledger coverage, 9 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 1 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:17:40.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 2 | 0 | 505.242 | 0 |

Follow share in the after-window: 20 of 157 producer runs (12.7%)

## elephant

Coverage: 960 rows, 2026-11-27T17:45:00.000Z → 2026-12-11T23:49:57.000Z, 14.3 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 72 | 0 | 0 | 43.50 | 0 | 0 | 0 | 49 | 0 | 0 | 0 | dry-run 69, unset 3 | 23 | 0 |
| Forests | 185 | 1 | 1 | 158.25 | 51 | 0 | 0 | 130 | 0.000871049 | 0.00000550432 | 0.00000551826 | dry-run 173, unset 12 | 2 | 2 |
| IntelligentDesign | 59 | 0 | 0 | 136.04 | 29 | 0 | 0 | 0 | 0.000204352 | 0.00000150218 | 0.00000150218 | dry-run 54, unset 5 | 30 | 22 |
| Lamarck | 116 | 0 | 0 | 97.87 | 12 | 0 | 0 | 102 | 0.0000360192 | 3.68047e-7 | 3.68047e-7 | dry-run 105, unset 11 | 2 | 1 |
| Ockham | 61 | 0 | 0 | 47.93 | 5 | 0 | 0 | 55 | 0.0000179871 | 3.75316e-7 | 3.75316e-7 | dry-run 56, unset 5 | 1 | 1 |
| discovery | 68 | 0 | 0 | 76.14 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 58, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 68 | 68 | 0 | 7.49 |  |
| actualsValidation | 64 | 49 | 0 | 2.68 |  |
| fxDaily | 63 | 0 | 0 | 3.21 |  |
| quality | 70 | 8 | 1 | 57.46 | none 13 |
| snapshot | 64 | 0 | 0 | 15.79 | none 63, skipped 1 |
| validation | 70 | 0 | 1 | 363.68 |  |

## other

Coverage: 1622 rows, 2026-11-27T16:56:36.000Z → 2026-12-12T02:58:50.000Z, 14.4 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 48 | 0 | 0 | 73.19 | 13 | 0 | 0 | 0 | 0.000013837 | 1.89051e-7 | 1.89051e-7 | unset 48 | 35 | 8 |
| learn | 259 | 0 | 1 | 323.65 | 22 | 0 | 0 | 227 | 0 | 0 | 0 | unset 259 | 9 | 22 |
| sampler | 296 | 85 | 1 | 655.78 | 258 | 0 | 0 | 6 | 0 | 0 | 0 | unset 296 | 26 | 258 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 3 | 0 | 0 | 287.53 |  |
| easy | 429 | 4 | 0 | 643.51 |  |
| industry | 52 | 0 | 0 | 32.81 |  |
| location | 34 | 0 | 0 | 22.02 |  |
| scorer | 455 | 421 | 1 | 337.32 |  |
| worldUncertaintyIndex | 46 | 0 | 0 | 0.19 |  |

## rocket

Coverage: 2574 rows, 2026-11-27T17:02:08.000Z → 2026-12-12T04:19:34.000Z, 14.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 632 | 0 | 1 | 931.87 | 17 | 0 | 0 | 590 | 0 | 0 | 0 | dry-run 577, fallback-no-table 1, unset 54 | 24 | 17 |
| sampler | 1649 | 102 | 7 | 2140.88 | 1530 | 0 | 0 | 24 | 0 | 0 | 0 | dry-run 1463, fallback-no-table 1, unset 185 | 85 | 1530 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 293 | 2 | 1 | 344.09 | none 1, samples 276 |

## sloth

Coverage: 4202 rows, 2026-11-27T17:03:58.000Z → 2026-12-12T04:15:47.000Z, 14.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 126 | 0 | 0 | 71.46 | 0 | 0 | 0 | 99 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 1, unset 10 | 27 | 0 |
| Forests | 602 | 0 | 0 | 525.36 | 201 | 0 | 0 | 395 | 0.00348703 | 0.00000663739 | 0.00000663739 | dry-run 58, fallback-ineligible 466, follow 9, unset 69 | 6 | 11 |
| IntelligentDesign | 136 | 0 | 1 | 292.10 | 30 | 0 | 0 | 0 | 0.0000464005 | 1.5885e-7 | 1.59663e-7 | dry-run 13, fallback-ineligible 112, follow 1, unset 10 | 105 | 10 |
| Lamarck | 256 | 0 | 0 | 227.64 | 17 | 0 | 0 | 232 | 0.000162515 | 7.1391e-7 | 7.1391e-7 | dry-run 34, fallback-ineligible 190, follow 3, unset 29 | 7 | 0 |
| Ockham | 140 | 0 | 1 | 116.08 | 37 | 0 | 0 | 101 | 0.000188402 | 0.00000162305 | 0.00000162701 | dry-run 14, fallback-ineligible 106, follow 5, unset 15 | 1 | 3 |
| discovery | 141 | 0 | 0 | 154.41 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 1, unset 15 | 140 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 695 | 18 | 4 | 948.61 | 634 | 0 | 0 | 22 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, unset 70 | 34 | 634 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 147 | 0 | 0 | 29.40 |  |
| exchange | 129 | 0 | 1 | 32.60 |  |
| fx | 132 | 0 | 0 | 49.15 |  |
| industry | 134 | 0 | 0 | 85.87 |  |
| location | 151 | 1 | 1 | 97.85 |  |
| team | 419 | 2 | 2 | 493.91 | none 7, samples 389 |
| team-ID | 129 | 0 | 0 | 89.32 |  |
| team-backprop | 124 | 0 | 0 | 19.96 |  |
| team-discovery | 130 | 0 | 0 | 50.24 | none 21 |
| team-forests | 142 | 0 | 0 | 0.57 |  |
| team-lamarck | 133 | 0 | 0 | 104.52 |  |
| team-ockham | 122 | 0 | 0 | 0.49 |  |
| team-terminal | 135 | 0 | 0 | 8.93 | samples 112 |
