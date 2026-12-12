# Producer return (producer-return-v1)

Generated: 2026-12-12T11:36:27.000Z | GRQ version: 1.2.151 | Window: 28 days | Half-life: 7 days

Coverage: 9527 rows, 2026-11-27T16:56:36.000Z → 2026-12-12T10:48:20.000Z, 14.7 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-12T10:48:20.000Z | 5464 | 0.03 | 0.996697 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 5 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 15 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 51 |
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
| Lamarck | 2 | 20 | 14 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 91 |
| Ockham | 1 | 10 | 23 |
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

Follow: eligible: 14.618090277777778 days of ledger coverage, 9 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 14.66638888888889 days of ledger coverage, 9 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 14.73914351851852 days of ledger coverage, 9 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 1 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 2 | 0 | 616.711 | 0 |

Follow share in the after-window: 63 of 201 producer runs (31.3%)

## elephant

Coverage: 984 rows, 2026-11-27T17:45:00.000Z → 2026-12-12T08:35:03.000Z, 14.6 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 78 | 0 | 0 | 47.02 | 0 | 0 | 0 | 53 | 0 | 0 | 0 | dry-run 75, unset 3 | 25 | 0 |
| Forests | 193 | 1 | 1 | 165.01 | 53 | 0 | 0 | 136 | 0.00105218 | 0.00000637666 | 0.00000639228 | dry-run 181, unset 12 | 2 | 2 |
| IntelligentDesign | 59 | 0 | 0 | 136.04 | 29 | 0 | 0 | 0 | 0.000204352 | 0.00000150218 | 0.00000150218 | dry-run 54, unset 5 | 30 | 22 |
| Lamarck | 120 | 0 | 0 | 101.26 | 13 | 0 | 0 | 105 | 0.0000374226 | 3.69557e-7 | 3.69557e-7 | dry-run 109, unset 11 | 2 | 1 |
| Ockham | 61 | 0 | 0 | 47.93 | 5 | 0 | 0 | 55 | 0.0000179871 | 3.75316e-7 | 3.75316e-7 | dry-run 56, unset 5 | 1 | 1 |
| discovery | 68 | 0 | 0 | 76.14 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 58, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 68 | 68 | 0 | 7.49 |  |
| actualsValidation | 66 | 49 | 0 | 2.97 |  |
| fxDaily | 65 | 0 | 0 | 3.24 |  |
| quality | 70 | 8 | 1 | 57.46 | none 13 |
| snapshot | 65 | 0 | 0 | 15.96 | none 63, skipped 2 |
| validation | 71 | 0 | 1 | 367.77 |  |

## other

Coverage: 1654 rows, 2026-11-27T16:56:36.000Z → 2026-12-12T10:23:53.000Z, 14.7 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 49 | 0 | 0 | 73.22 | 13 | 0 | 0 | 0 | 0.000013837 | 1.88985e-7 | 1.88985e-7 | unset 49 | 36 | 8 |
| learn | 259 | 0 | 1 | 323.65 | 22 | 0 | 0 | 227 | 0 | 0 | 0 | unset 259 | 9 | 22 |
| sampler | 301 | 85 | 1 | 663.41 | 263 | 0 | 0 | 6 | 0 | 0 | 0 | unset 301 | 26 | 263 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 4 | 1 | 0 | 351.71 |  |
| easy | 441 | 5 | 0 | 661.52 |  |
| industry | 54 | 0 | 0 | 34.19 |  |
| location | 34 | 0 | 0 | 22.02 |  |
| scorer | 466 | 432 | 1 | 345.92 |  |
| worldUncertaintyIndex | 46 | 0 | 0 | 0.19 |  |

## rocket

Coverage: 2612 rows, 2026-11-27T17:02:08.000Z → 2026-12-12T09:01:44.000Z, 14.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 642 | 0 | 1 | 946.14 | 18 | 0 | 0 | 599 | 0 | 0 | 0 | dry-run 587, fallback-no-table 1, unset 54 | 24 | 18 |
| sampler | 1677 | 102 | 7 | 2177.01 | 1558 | 0 | 0 | 24 | 0 | 0 | 0 | dry-run 1491, fallback-no-table 1, unset 185 | 85 | 1558 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 293 | 2 | 1 | 344.09 | none 1, samples 276 |

## sloth

Coverage: 4277 rows, 2026-11-27T17:03:58.000Z → 2026-12-12T10:48:20.000Z, 14.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 127 | 0 | 0 | 71.74 | 0 | 0 | 0 | 100 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 2, unset 10 | 27 | 0 |
| Forests | 632 | 0 | 0 | 550.78 | 219 | 0 | 0 | 407 | 0.00416867 | 0.0000075686 | 0.0000075686 | dry-run 58, fallback-ineligible 467, follow 38, unset 69 | 6 | 11 |
| IntelligentDesign | 137 | 0 | 1 | 294.70 | 30 | 0 | 0 | 0 | 0.0000464005 | 1.5745e-7 | 1.58256e-7 | dry-run 13, fallback-ineligible 112, follow 2, unset 10 | 106 | 10 |
| Lamarck | 259 | 0 | 0 | 230.10 | 17 | 0 | 0 | 235 | 0.000162515 | 7.06278e-7 | 7.06278e-7 | dry-run 34, fallback-ineligible 190, follow 6, unset 29 | 7 | 0 |
| Ockham | 145 | 0 | 1 | 120.21 | 37 | 0 | 0 | 106 | 0.000188402 | 0.00000156734 | 0.00000157112 | dry-run 14, fallback-ineligible 106, follow 10, unset 15 | 1 | 3 |
| discovery | 144 | 0 | 0 | 157.93 | 0 | 0 | 4 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 4, unset 15 | 140 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 696 | 18 | 4 | 949.94 | 635 | 0 | 0 | 22 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 1, unset 70 | 34 | 635 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 150 | 0 | 0 | 30.03 |  |
| exchange | 131 | 0 | 1 | 33.13 |  |
| fx | 135 | 0 | 0 | 50.35 |  |
| industry | 137 | 0 | 0 | 87.86 |  |
| location | 153 | 1 | 1 | 99.18 |  |
| team | 420 | 2 | 2 | 495.12 | none 7, samples 390 |
| team-ID | 131 | 0 | 0 | 90.84 |  |
| team-backprop | 130 | 0 | 0 | 21.06 |  |
| team-discovery | 131 | 0 | 0 | 50.68 | none 22 |
| team-forests | 145 | 0 | 0 | 0.59 |  |
| team-lamarck | 133 | 0 | 0 | 104.52 |  |
| team-ockham | 126 | 0 | 0 | 0.51 |  |
| team-terminal | 136 | 0 | 0 | 8.99 | samples 113 |
