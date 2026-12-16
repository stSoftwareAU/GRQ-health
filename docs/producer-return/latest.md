# Producer return (producer-return-v1)

Generated: 2026-12-16T14:32:15.000Z | GRQ version: 1.2.181 | Window: 28 days | Half-life: 7 days

Coverage: 12326 rows, 2026-11-27T16:56:36.000Z → 2026-12-16T13:15:28.000Z, 18.8 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 3.01 | 0.742245 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-16T13:15:28.000Z | 1138 | 0.05 | 0.994734 |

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

Follow: eligible: 18.70650462962963 days of ledger coverage, 13 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 18.84259259259259 days of ledger coverage, 13 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 18.77082175925926 days of ledger coverage, 13 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 5 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 6 | 0 | 2562.61 | 0 |

Follow share in the after-window: 746 of 884 producer runs (84.4%)

## elephant

Coverage: 1263 rows, 2026-11-27T17:45:00.000Z → 2026-12-16T10:42:22.000Z, 18.7 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 103 | 0 | 0 | 60.87 | 0 | 0 | 0 | 72 | 0 | 0 | 0 | dry-run 100, unset 3 | 31 | 0 |
| Forests | 249 | 1 | 1 | 218.06 | 71 | 0 | 0 | 174 | 0.00200349 | 0.0000233349 | 0.00000997503 | dry-run 237, unset 12 | 2 | 2 |
| IntelligentDesign | 81 | 0 | 0 | 186.87 | 44 | 0 | 0 | 0 | 0.000212875 | 0 | 0.00000107597 | dry-run 76, unset 5 | 37 | 34 |
| Lamarck | 159 | 0 | 0 | 135.09 | 15 | 0 | 0 | 142 | 0.0000601852 | 0 | 4.22516e-7 | dry-run 148, unset 11 | 2 | 1 |
| Ockham | 70 | 0 | 0 | 55.76 | 6 | 0 | 0 | 63 | 0.0000181708 | 3.02215e-8 | 3.15322e-7 | dry-run 65, unset 5 | 1 | 1 |
| discovery | 83 | 0 | 0 | 79.43 | 0 | 0 | 16 | 0 | 0 | 0 | 0 | dry-run 73, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 81 | 81 | 0 | 9.56 |  |
| actualsValidation | 85 | 49 | 0 | 5.31 |  |
| fxDaily | 89 | 0 | 0 | 4.48 |  |
| quality | 88 | 13 | 1 | 76.51 | none 18 |
| snapshot | 84 | 0 | 0 | 20.31 | none 63, skipped 21 |
| validation | 91 | 0 | 1 | 467.35 |  |

## other

Coverage: 2079 rows, 2026-11-27T16:56:36.000Z → 2026-12-16T09:10:53.000Z, 18.7 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 53 | 0 | 0 | 82.30 | 14 | 0 | 0 | 0 | 0.000013837 | 0 | 1.65493e-7 | unset 53 | 39 | 9 |
| learn | 340 | 0 | 1 | 418.08 | 33 | 0 | 0 | 297 | 0 | 0 | 0 | unset 340 | 9 | 33 |
| sampler | 365 | 87 | 1 | 829.45 | 317 | 0 | 0 | 8 | 0 | 0 | 0 | unset 365 | 32 | 317 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 5 | 1 | 0 | 437.31 |  |
| easy | 561 | 8 | 0 | 841.43 |  |
| industry | 64 | 0 | 0 | 40.49 |  |
| location | 44 | 0 | 0 | 28.44 |  |
| scorer | 593 | 547 | 1 | 437.16 |  |
| worldUncertaintyIndex | 54 | 0 | 0 | 0.24 |  |

## rocket

Coverage: 3379 rows, 2026-11-27T17:02:08.000Z → 2026-12-16T13:15:28.000Z, 18.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 827 | 0 | 1 | 1211.28 | 26 | 0 | 0 | 775 | 0 | 0 | 0 | dry-run 772, fallback-no-table 1, unset 54 | 24 | 26 |
| sampler | 2174 | 102 | 7 | 2792.11 | 2051 | 0 | 0 | 27 | 0 | 0 | 0 | dry-run 1987, fallback-no-table 2, unset 185 | 86 | 2051 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 378 | 3 | 1 | 443.04 | none 2, samples 359 |

## sloth

Coverage: 5605 rows, 2026-11-27T17:03:58.000Z → 2026-12-16T11:33:57.000Z, 18.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 150 | 0 | 0 | 82.28 | 0 | 0 | 0 | 121 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 25, unset 10 | 29 | 0 |
| Forests | 1061 | 0 | 0 | 933.71 | 329 | 0 | 0 | 726 | 0.00971669 | 0.0000182799 | 0.0000110921 | dry-run 58, fallback-ineligible 467, follow 467, unset 69 | 6 | 16 |
| IntelligentDesign | 177 | 0 | 1 | 380.90 | 57 | 0 | 0 | 0 | 0.000057034 | 1.65667e-7 | 1.51187e-7 | dry-run 13, fallback-ineligible 112, follow 42, unset 10 | 119 | 33 |
| Lamarck | 313 | 0 | 0 | 275.41 | 25 | 0 | 0 | 281 | 0.000225586 | 0.00000129451 | 8.36541e-7 | dry-run 34, fallback-ineligible 190, follow 60, unset 29 | 7 | 0 |
| Ockham | 225 | 0 | 1 | 186.82 | 53 | 0 | 0 | 170 | 0.0002011 | 3.42774e-7 | 0.00000103169 | dry-run 14, fallback-ineligible 106, follow 90, unset 15 | 1 | 4 |
| discovery | 175 | 0 | 0 | 168.09 | 0 | 0 | 35 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 35, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 721 | 18 | 4 | 981.59 | 657 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 26, unset 70 | 34 | 657 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 199 | 0 | 0 | 39.58 |  |
| exchange | 175 | 0 | 1 | 48.18 |  |
| fx | 182 | 0 | 0 | 65.56 |  |
| industry | 175 | 0 | 0 | 111.58 |  |
| location | 207 | 1 | 1 | 134.18 |  |
| team | 554 | 2 | 2 | 648.04 | none 7, samples 519 |
| team-ID | 174 | 0 | 0 | 121.31 |  |
| team-backprop | 165 | 0 | 0 | 26.82 |  |
| team-discovery | 170 | 0 | 0 | 66.52 | none 61 |
| team-forests | 189 | 0 | 0 | 0.77 |  |
| team-lamarck | 174 | 4 | 0 | 134.95 |  |
| team-ockham | 159 | 0 | 0 | 0.64 |  |
| team-terminal | 180 | 0 | 0 | 11.28 | samples 146 |
