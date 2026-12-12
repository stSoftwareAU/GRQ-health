# Producer return (producer-return-v1)

Generated: 2026-12-12T18:19:56.000Z | GRQ version: 1.2.151 | Window: 28 days | Half-life: 7 days

Coverage: 9672 rows, 2026-11-27T16:56:36.000Z → 2026-12-12T17:13:50.000Z, 15.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-12T17:13:50.000Z | 5551 | 0.05 | 0.995465 |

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
| Forests | 4 | 40 | 92 |
| Ockham | 1 | 10 | 22 |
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

Follow: eligible: 15.008125 days of ledger coverage, 9 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 14.931527777777777 days of ledger coverage, 9 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 1 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 2 | 0 | 720.143 | 0 |

Follow share in the after-window: 100 of 238 producer runs (42.0%)

## elephant

Coverage: 990 rows, 2026-11-27T17:45:00.000Z → 2026-12-12T08:35:03.000Z, 14.6 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 78 | 0 | 0 | 47.02 | 0 | 0 | 0 | 53 | 0 | 0 | 0 | dry-run 75, unset 3 | 25 | 0 |
| Forests | 194 | 1 | 1 | 165.96 | 54 | 0 | 0 | 136 | 0.00107984 | 0.00000650665 | 0.00000652263 | dry-run 182, unset 12 | 2 | 2 |
| IntelligentDesign | 59 | 0 | 0 | 136.04 | 29 | 0 | 0 | 0 | 0.000204352 | 0.00000150218 | 0.00000150218 | dry-run 54, unset 5 | 30 | 22 |
| Lamarck | 120 | 0 | 0 | 101.26 | 13 | 0 | 0 | 105 | 0.0000374226 | 3.69557e-7 | 3.69557e-7 | dry-run 109, unset 11 | 2 | 1 |
| Ockham | 61 | 0 | 0 | 47.93 | 5 | 0 | 0 | 55 | 0.0000179871 | 3.75316e-7 | 3.75316e-7 | dry-run 56, unset 5 | 1 | 1 |
| discovery | 68 | 0 | 0 | 76.14 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 58, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 68 | 68 | 0 | 7.49 |  |
| actualsValidation | 67 | 49 | 0 | 3.06 |  |
| fxDaily | 65 | 0 | 0 | 3.24 |  |
| quality | 72 | 8 | 1 | 57.48 | none 13 |
| snapshot | 65 | 0 | 0 | 15.96 | none 63, skipped 2 |
| validation | 73 | 0 | 1 | 378.80 |  |

## other

Coverage: 1675 rows, 2026-11-27T16:56:36.000Z → 2026-12-12T14:30:14.000Z, 14.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 49 | 0 | 0 | 73.22 | 13 | 0 | 0 | 0 | 0.000013837 | 1.88985e-7 | 1.88985e-7 | unset 49 | 36 | 8 |
| learn | 266 | 0 | 1 | 331.58 | 23 | 0 | 0 | 233 | 0 | 0 | 0 | unset 266 | 9 | 23 |
| sampler | 303 | 85 | 1 | 673.24 | 265 | 0 | 0 | 6 | 0 | 0 | 0 | unset 303 | 26 | 265 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 4 | 1 | 0 | 351.71 |  |
| easy | 453 | 5 | 0 | 679.50 |  |
| industry | 54 | 0 | 0 | 34.19 |  |
| location | 34 | 0 | 0 | 22.02 |  |
| scorer | 466 | 432 | 1 | 345.92 |  |
| worldUncertaintyIndex | 46 | 0 | 0 | 0.19 |  |

## rocket

Coverage: 2659 rows, 2026-11-27T17:02:08.000Z → 2026-12-12T17:13:50.000Z, 15.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 652 | 0 | 1 | 959.53 | 18 | 0 | 0 | 609 | 0 | 0 | 0 | dry-run 597, fallback-no-table 1, unset 54 | 24 | 18 |
| sampler | 1707 | 102 | 7 | 2216.22 | 1588 | 0 | 0 | 24 | 0 | 0 | 0 | dry-run 1520, fallback-no-table 2, unset 185 | 85 | 1588 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 300 | 2 | 1 | 352.83 | none 1, samples 283 |

## sloth

Coverage: 4348 rows, 2026-11-27T17:03:58.000Z → 2026-12-12T15:25:22.000Z, 14.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 130 | 0 | 0 | 72.72 | 0 | 0 | 0 | 103 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 5, unset 10 | 27 | 0 |
| Forests | 652 | 0 | 0 | 567.64 | 230 | 0 | 0 | 416 | 0.00439444 | 0.00000774154 | 0.00000774154 | dry-run 58, fallback-ineligible 467, follow 58, unset 69 | 6 | 11 |
| IntelligentDesign | 138 | 0 | 1 | 297.29 | 30 | 0 | 0 | 0 | 0.0000464005 | 1.56076e-7 | 1.56878e-7 | dry-run 13, fallback-ineligible 112, follow 3, unset 10 | 107 | 10 |
| Lamarck | 261 | 0 | 0 | 231.75 | 18 | 0 | 0 | 236 | 0.000163671 | 7.06253e-7 | 7.06253e-7 | dry-run 34, fallback-ineligible 190, follow 8, unset 29 | 7 | 0 |
| Ockham | 153 | 0 | 1 | 126.67 | 37 | 0 | 0 | 114 | 0.000188402 | 0.00000148732 | 0.0000014908 | dry-run 14, fallback-ineligible 106, follow 18, unset 15 | 1 | 3 |
| discovery | 146 | 0 | 0 | 160.20 | 0 | 0 | 6 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 6, unset 15 | 140 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 697 | 18 | 4 | 951.23 | 636 | 0 | 0 | 22 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 2, unset 70 | 34 | 636 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 152 | 0 | 0 | 30.40 |  |
| exchange | 134 | 0 | 1 | 33.82 |  |
| fx | 139 | 0 | 0 | 51.77 |  |
| industry | 138 | 0 | 0 | 88.57 |  |
| location | 155 | 1 | 1 | 100.47 |  |
| team | 432 | 2 | 2 | 506.33 | none 7, samples 399 |
| team-ID | 131 | 0 | 0 | 90.84 |  |
| team-backprop | 132 | 0 | 0 | 21.30 |  |
| team-discovery | 134 | 0 | 0 | 52.12 | none 25 |
| team-forests | 148 | 0 | 0 | 0.60 |  |
| team-lamarck | 133 | 0 | 0 | 104.52 |  |
| team-ockham | 128 | 0 | 0 | 0.52 |  |
| team-terminal | 136 | 0 | 0 | 8.99 | samples 113 |
