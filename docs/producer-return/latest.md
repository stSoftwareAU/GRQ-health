# Producer return (producer-return-v1)

Generated: 2026-12-21T23:27:35.000Z | GRQ version: 1.2.204 | Window: 28 days | Half-life: 7 days

Coverage: 16239 rows, 2026-11-27T16:56:36.000Z → 2026-12-21T22:38:16.000Z, 24.2 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 8.38 | 0.436052 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-21T22:38:16.000Z | 3511 | 0.03 | 0.996615 |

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

Follow: eligible: 24.09841435185185 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 24.15915509259259 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 24.232152777777777 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 10 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 11 | 0 | 5101.26 | 0 |

Follow share in the after-window: 1701 of 1840 producer runs (92.4%)

## elephant

Coverage: 1631 rows, 2026-11-27T17:45:00.000Z → 2026-12-21T20:06:43.000Z, 24.1 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 126 | 0 | 0 | 74.60 | 0 | 0 | 0 | 89 | 0 | 0 | 0 | dry-run 123, unset 3 | 37 | 0 |
| Forests | 326 | 1 | 1 | 285.20 | 110 | 0 | 0 | 212 | 0.00261643 | 0.0000141658 | 0.000010778 | dry-run 314, unset 12 | 2 | 4 |
| IntelligentDesign | 109 | 0 | 1 | 252.47 | 61 | 0 | 0 | 0 | 0.000242288 | 3.00532e-7 | 7.41783e-7 | dry-run 104, unset 5 | 47 | 47 |
| Lamarck | 208 | 0 | 0 | 176.41 | 19 | 0 | 0 | 187 | 0.000110766 | 8.03646e-7 | 6.83164e-7 | dry-run 197, unset 11 | 2 | 1 |
| Ockham | 92 | 0 | 0 | 74.20 | 14 | 0 | 0 | 77 | 0.0000361716 | 7.41708e-7 | 5.633e-7 | dry-run 87, unset 5 | 1 | 1 |
| discovery | 109 | 0 | 0 | 86.54 | 0 | 0 | 42 | 0 | 0 | 0 | 0 | dry-run 99, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 104 | 99 | 0 | 12.78 |  |
| actualsValidation | 104 | 49 | 0 | 7.76 |  |
| fxDaily | 114 | 0 | 0 | 5.68 |  |
| quality | 106 | 14 | 1 | 90.83 | none 24 |
| snapshot | 115 | 0 | 0 | 26.99 | none 63, skipped 52 |
| validation | 118 | 0 | 1 | 611.32 |  |

## other

Coverage: 2805 rows, 2026-11-27T16:56:36.000Z → 2026-12-21T21:00:15.000Z, 24.2 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 69 | 0 | 0 | 102.87 | 17 | 0 | 0 | 0 | 0.000013837 | 0 | 1.03064e-7 | unset 69 | 52 | 12 |
| learn | 435 | 0 | 1 | 539.03 | 43 | 0 | 0 | 382 | 0 | 0 | 0 | unset 435 | 9 | 43 |
| sampler | 571 | 227 | 1 | 1033.10 | 382 | 0 | 0 | 11 | 0 | 0 | 0 | unset 571 | 37 | 382 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 7 | 1 | 0 | 545.98 |  |
| easy | 741 | 9 | 0 | 1101.71 |  |
| industry | 78 | 7 | 0 | 44.86 |  |
| location | 65 | 12 | 0 | 34.36 |  |
| scorer | 765 | 585 | 1 | 566.86 |  |
| worldUncertaintyIndex | 74 | 0 | 0 | 0.32 |  |

## rocket

Coverage: 4375 rows, 2026-11-27T17:02:08.000Z → 2026-12-21T20:51:19.000Z, 24.2 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1096 | 0 | 3 | 1596.08 | 31 | 0 | 0 | 1037 | 0 | 0 | 0 | dry-run 1041, fallback-no-table 1, unset 54 | 24 | 31 |
| sampler | 2789 | 102 | 9 | 3554.66 | 2656 | 0 | 0 | 34 | 0 | 0 | 0 | dry-run 2602, fallback-no-table 2, unset 185 | 87 | 2656 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 490 | 3 | 1 | 573.20 | none 2, samples 471 |

## sloth

Coverage: 7428 rows, 2026-11-27T17:03:58.000Z → 2026-12-21T22:38:16.000Z, 24.2 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 193 | 0 | 0 | 105.62 | 0 | 0 | 0 | 158 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 68, unset 10 | 35 | 0 |
| Forests | 1693 | 0 | 3 | 1471.49 | 628 | 0 | 0 | 1056 | 0.0140321 | 0.0000113822 | 0.0000102958 | dry-run 58, fallback-ineligible 467, follow 1099, unset 69 | 6 | 33 |
| IntelligentDesign | 214 | 0 | 1 | 465.93 | 72 | 0 | 0 | 0 | 0.0000742467 | 1.8662e-7 | 1.67704e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 78, unset 10 | 141 | 44 |
| Lamarck | 386 | 0 | 0 | 335.64 | 26 | 0 | 0 | 353 | 0.000229436 | 4.80599e-7 | 6.31087e-7 | dry-run 34, fallback-ineligible 190, follow 133, unset 29 | 7 | 0 |
| Ockham | 324 | 0 | 2 | 270.78 | 96 | 0 | 0 | 225 | 0.000319207 | 0.00000108104 | 0.00000114451 | dry-run 14, fallback-ineligible 106, follow 189, unset 15 | 1 | 4 |
| discovery | 221 | 0 | 0 | 177.44 | 0 | 0 | 81 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 81, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 747 | 18 | 4 | 1014.73 | 683 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 52, unset 70 | 34 | 683 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 265 | 0 | 0 | 52.10 |  |
| exchange | 224 | 0 | 1 | 73.33 |  |
| fx | 229 | 0 | 0 | 79.43 |  |
| industry | 245 | 0 | 0 | 156.24 |  |
| location | 267 | 1 | 1 | 173.10 |  |
| team | 720 | 2 | 2 | 838.56 | none 10, samples 679 |
| team-ID | 229 | 0 | 0 | 161.08 |  |
| team-backprop | 227 | 0 | 0 | 38.76 |  |
| team-discovery | 226 | 0 | 0 | 89.09 | none 117 |
| team-forests | 241 | 0 | 0 | 1.01 |  |
| team-lamarck | 227 | 4 | 1 | 178.16 |  |
| team-ockham | 224 | 0 | 0 | 0.95 |  |
| team-terminal | 246 | 0 | 0 | 15.49 | samples 206 |
