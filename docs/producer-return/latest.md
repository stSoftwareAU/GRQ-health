# Producer return (producer-return-v1)

Generated: 2026-12-17T03:58:43.000Z | GRQ version: 1.2.180 | Window: 28 days | Half-life: 7 days

Coverage: 12751 rows, 2026-11-27T16:56:36.000Z → 2026-12-17T02:41:53.000Z, 19.4 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 3.57 | 0.702203 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-17T02:37:23.000Z | 1393 | 0.06 | 0.994423 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 10 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 58 |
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
| Lamarck | 2 | 20 | 13 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 101 |
| Ockham | 1 | 10 | 15 |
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

Follow: eligible: 19.117199074074072 days of ledger coverage, 14 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 19.399479166666666 days of ledger coverage, 14 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 19.396215277777777 days of ledger coverage, 14 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 6 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 7 | 0 | 2857.56 | 0 |

Follow share in the after-window: 859 of 997 producer runs (86.2%)

## elephant

Coverage: 1302 rows, 2026-11-27T17:45:00.000Z → 2026-12-16T20:33:46.000Z, 19.1 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 106 | 0 | 0 | 62.96 | 0 | 0 | 0 | 73 | 0 | 0 | 0 | dry-run 103, unset 3 | 33 | 0 |
| Forests | 256 | 1 | 1 | 224.06 | 72 | 0 | 0 | 180 | 0.00200747 | 0.0000201621 | 0.00000980241 | dry-run 244, unset 12 | 2 | 2 |
| IntelligentDesign | 82 | 0 | 0 | 189.95 | 45 | 0 | 0 | 0 | 0.000212875 | 0 | 0.00000104015 | dry-run 77, unset 5 | 37 | 35 |
| Lamarck | 166 | 0 | 0 | 141.42 | 15 | 0 | 0 | 149 | 0.0000601852 | 0 | 3.93231e-7 | dry-run 155, unset 11 | 2 | 1 |
| Ockham | 71 | 0 | 0 | 56.58 | 6 | 0 | 0 | 64 | 0.0000181708 | 2.66022e-8 | 3.06897e-7 | dry-run 66, unset 5 | 1 | 1 |
| discovery | 85 | 0 | 0 | 80.00 | 0 | 0 | 18 | 0 | 0 | 0 | 0 | dry-run 75, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 86 | 86 | 0 | 10.02 |  |
| actualsValidation | 88 | 49 | 0 | 5.71 |  |
| fxDaily | 90 | 0 | 0 | 4.69 |  |
| quality | 89 | 13 | 1 | 77.15 | none 19 |
| snapshot | 88 | 0 | 0 | 20.92 | none 63, skipped 25 |
| validation | 95 | 0 | 1 | 490.04 |  |

## other

Coverage: 2152 rows, 2026-11-27T16:56:36.000Z → 2026-12-17T02:41:53.000Z, 19.4 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 54 | 0 | 0 | 83.48 | 15 | 0 | 0 | 0 | 0.000013837 | 0 | 1.61707e-7 | unset 54 | 39 | 10 |
| learn | 353 | 0 | 1 | 433.70 | 34 | 0 | 0 | 309 | 0 | 0 | 0 | unset 353 | 9 | 34 |
| sampler | 374 | 87 | 1 | 859.35 | 325 | 0 | 0 | 8 | 0 | 0 | 0 | unset 374 | 33 | 325 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 5 | 1 | 0 | 437.31 |  |
| easy | 585 | 9 | 0 | 877.46 |  |
| industry | 65 | 0 | 0 | 41.14 |  |
| location | 47 | 0 | 0 | 30.38 |  |
| scorer | 614 | 568 | 1 | 453.54 |  |
| worldUncertaintyIndex | 55 | 0 | 0 | 0.24 |  |

## rocket

Coverage: 3491 rows, 2026-11-27T17:02:08.000Z → 2026-12-17T02:37:23.000Z, 19.4 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 862 | 0 | 1 | 1261.09 | 27 | 0 | 0 | 809 | 0 | 0 | 0 | dry-run 807, fallback-no-table 1, unset 54 | 24 | 27 |
| sampler | 2237 | 102 | 7 | 2870.33 | 2113 | 0 | 0 | 28 | 0 | 0 | 0 | dry-run 2050, fallback-no-table 2, unset 185 | 86 | 2113 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 392 | 3 | 1 | 459.16 | none 2, samples 373 |

## sloth

Coverage: 5806 rows, 2026-11-27T17:03:58.000Z → 2026-12-17T02:34:31.000Z, 19.4 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 154 | 0 | 0 | 84.02 | 0 | 0 | 0 | 124 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 29, unset 10 | 30 | 0 |
| Forests | 1138 | 0 | 0 | 1000.68 | 359 | 0 | 0 | 773 | 0.0100666 | 0.0000156204 | 0.0000107286 | dry-run 58, fallback-ineligible 467, follow 544, unset 69 | 6 | 17 |
| IntelligentDesign | 183 | 0 | 1 | 393.90 | 60 | 0 | 0 | 0 | 0.000057034 | 1.37762e-7 | 1.44795e-7 | dry-run 13, fallback-ineligible 112, follow 48, unset 10 | 122 | 36 |
| Lamarck | 324 | 0 | 0 | 284.35 | 25 | 0 | 0 | 292 | 0.000225586 | 0.00000100348 | 8.04897e-7 | dry-run 34, fallback-ineligible 190, follow 71, unset 29 | 7 | 0 |
| Ockham | 234 | 0 | 1 | 194.22 | 56 | 0 | 0 | 176 | 0.0002097 | 4.7926e-7 | 0.00000102904 | dry-run 14, fallback-ineligible 106, follow 99, unset 15 | 1 | 4 |
| discovery | 179 | 0 | 0 | 168.78 | 0 | 0 | 39 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 39, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 723 | 18 | 4 | 984.19 | 659 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 28, unset 70 | 34 | 659 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 204 | 0 | 0 | 40.55 |  |
| exchange | 180 | 0 | 1 | 50.83 |  |
| fx | 187 | 0 | 0 | 66.93 |  |
| industry | 185 | 0 | 0 | 117.85 |  |
| location | 213 | 1 | 1 | 138.06 |  |
| team | 576 | 2 | 2 | 673.40 | none 7, samples 541 |
| team-ID | 176 | 0 | 0 | 122.80 |  |
| team-backprop | 176 | 0 | 0 | 28.77 |  |
| team-discovery | 173 | 0 | 0 | 67.85 | none 64 |
| team-forests | 194 | 0 | 0 | 0.80 |  |
| team-lamarck | 176 | 4 | 0 | 136.53 |  |
| team-ockham | 164 | 0 | 0 | 0.67 |  |
| team-terminal | 187 | 0 | 0 | 11.79 | samples 153 |
