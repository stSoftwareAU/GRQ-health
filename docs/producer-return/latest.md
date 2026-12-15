# Producer return (producer-return-v1)

Generated: 2026-12-15T18:25:44.000Z | GRQ version: 1.2.168 | Window: 28 days | Half-life: 7 days

Coverage: 11777 rows, 2026-11-27T16:56:36.000Z → 2026-12-15T17:36:38.000Z, 18.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 2.17 | 0.806452 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-15T17:36:38.000Z | 817 | 0.03 | 0.996629 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 12 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 56 |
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
| Forests | 4 | 40 | 98 |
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

Follow: eligible: 17.66925925925926 days of ledger coverage, 12 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 17.96193287037037 days of ledger coverage, 12 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 18.022685185185185 days of ledger coverage, 12 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 4 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 5 | 0 | 2188.81 | 0 |

Follow share in the after-window: 622 of 760 producer runs (81.8%)

## elephant

Coverage: 1205 rows, 2026-11-27T17:45:00.000Z → 2026-12-15T09:48:44.000Z, 17.7 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 97 | 0 | 0 | 57.16 | 0 | 0 | 0 | 68 | 0 | 0 | 0 | dry-run 94, unset 3 | 29 | 0 |
| Forests | 236 | 1 | 1 | 206.09 | 65 | 0 | 0 | 167 | 0.00164018 | 0.0000199629 | 0.0000083073 | dry-run 224, unset 12 | 2 | 2 |
| IntelligentDesign | 76 | 0 | 0 | 178.55 | 41 | 0 | 0 | 0 | 0.000212875 | 0 | 0.00000115567 | dry-run 71, unset 5 | 35 | 31 |
| Lamarck | 151 | 0 | 0 | 128.14 | 15 | 0 | 0 | 134 | 0.0000601852 | 0 | 4.57317e-7 | dry-run 140, unset 11 | 2 | 1 |
| Ockham | 68 | 0 | 0 | 53.83 | 5 | 0 | 0 | 62 | 0.0000179871 | 0 | 3.28204e-7 | dry-run 63, unset 5 | 1 | 1 |
| discovery | 82 | 0 | 0 | 79.08 | 0 | 0 | 15 | 0 | 0 | 0 | 0 | dry-run 72, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 78 | 78 | 0 | 8.84 |  |
| actualsValidation | 82 | 49 | 0 | 4.92 |  |
| fxDaily | 86 | 0 | 0 | 4.25 |  |
| quality | 83 | 10 | 1 | 63.61 | none 16 |
| snapshot | 79 | 0 | 0 | 19.38 | none 63, skipped 16 |
| validation | 87 | 0 | 1 | 451.41 |  |

## other

Coverage: 2001 rows, 2026-11-27T16:56:36.000Z → 2026-12-15T16:25:28.000Z, 18.0 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 52 | 0 | 0 | 80.35 | 13 | 0 | 0 | 0 | 0.000013837 | 0 | 1.71242e-7 | unset 52 | 39 | 8 |
| learn | 326 | 0 | 1 | 402.27 | 31 | 0 | 0 | 285 | 0 | 0 | 0 | unset 326 | 9 | 31 |
| sampler | 354 | 87 | 1 | 793.19 | 309 | 0 | 0 | 7 | 0 | 0 | 0 | unset 354 | 30 | 309 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 4 | 1 | 0 | 351.71 |  |
| easy | 537 | 7 | 0 | 805.41 |  |
| industry | 63 | 0 | 0 | 39.89 |  |
| location | 43 | 0 | 0 | 27.81 |  |
| scorer | 570 | 526 | 1 | 420.22 |  |
| worldUncertaintyIndex | 52 | 0 | 0 | 0.23 |  |

## rocket

Coverage: 3229 rows, 2026-11-27T17:02:08.000Z → 2026-12-15T16:07:19.000Z, 18.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 787 | 0 | 1 | 1152.92 | 26 | 0 | 0 | 735 | 0 | 0 | 0 | dry-run 732, fallback-no-table 1, unset 54 | 24 | 26 |
| sampler | 2078 | 102 | 7 | 2675.43 | 1956 | 0 | 0 | 26 | 0 | 0 | 0 | dry-run 1891, fallback-no-table 2, unset 185 | 86 | 1956 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 364 | 3 | 1 | 426.73 | none 2, samples 345 |

## sloth

Coverage: 5342 rows, 2026-11-27T17:03:58.000Z → 2026-12-15T17:36:38.000Z, 18.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 147 | 0 | 0 | 79.96 | 0 | 0 | 0 | 120 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 22, unset 10 | 27 | 0 |
| Forests | 975 | 0 | 0 | 858.99 | 297 | 0 | 0 | 672 | 0.00801673 | 0.0000164937 | 0.00000968255 | dry-run 58, fallback-ineligible 467, follow 381, unset 69 | 6 | 15 |
| IntelligentDesign | 171 | 0 | 1 | 369.37 | 52 | 0 | 0 | 0 | 0.000057034 | 2.0196e-7 | 1.566e-7 | dry-run 13, fallback-ineligible 112, follow 36, unset 10 | 118 | 28 |
| Lamarck | 305 | 0 | 0 | 268.78 | 25 | 0 | 0 | 273 | 0.000225586 | 0.00000164889 | 8.56132e-7 | dry-run 34, fallback-ineligible 190, follow 52, unset 29 | 7 | 0 |
| Ockham | 214 | 0 | 1 | 177.23 | 47 | 0 | 0 | 165 | 0.000191041 | 9.61206e-8 | 0.00000104509 | dry-run 14, fallback-ineligible 106, follow 79, unset 15 | 1 | 4 |
| discovery | 170 | 0 | 0 | 166.68 | 0 | 0 | 30 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 30, unset 15 | 140 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | n/a | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 717 | 18 | 4 | 976.29 | 654 | 0 | 0 | 24 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 22, unset 70 | 34 | 654 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 189 | 0 | 0 | 37.72 |  |
| exchange | 166 | 0 | 1 | 43.08 |  |
| fx | 175 | 0 | 0 | 63.48 |  |
| industry | 170 | 0 | 0 | 108.48 |  |
| location | 194 | 1 | 1 | 125.72 |  |
| team | 529 | 2 | 2 | 619.07 | none 7, samples 494 |
| team-ID | 162 | 0 | 0 | 112.51 |  |
| team-backprop | 159 | 0 | 0 | 25.82 |  |
| team-discovery | 157 | 0 | 0 | 61.73 | none 48 |
| team-forests | 177 | 0 | 0 | 0.72 |  |
| team-lamarck | 166 | 4 | 0 | 128.29 |  |
| team-ockham | 148 | 0 | 0 | 0.60 |  |
| team-terminal | 172 | 0 | 0 | 10.65 | samples 139 |
