# Producer return (producer-return-v1)

Generated: 2026-12-06T05:40:33.000Z | GRQ version: 1.2.126 | Window: 28 days | Half-life: 7 days

Coverage: 5570 rows, 2026-11-27T16:56:36.000Z → 2026-12-06T04:51:44.000Z, 8.5 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-06T04:51:44.000Z | 3179 | 0.03 | 0.996649 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 6 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 60 |
| Ockham | 1 | 10 | 9 |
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
| Forests | 4 | 40 | 89 |
| Ockham | 1 | 10 | 25 |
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

Follow: not eligible: 8.2 days of ledger coverage (minimum 14); 3 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 8.4 days of ledger coverage (minimum 14); 3 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 8.5 days of ledger coverage (minimum 14); 3 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 557 rows, 2026-11-27T17:45:00.000Z → 2026-12-05T21:36:17.000Z, 8.2 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 44 | 0 | 0 | 26.17 | 0 | 0 | 0 | 0 | dry-run 41, unset 3 | 12 | 0 |
| Forests | 103 | 0 | 1 | 91.11 | 44 | 0.00079264 | 0.00000869987 | 0.00000872817 | dry-run 91, unset 12 | 2 | 2 |
| IntelligentDesign | 30 | 0 | 0 | 73.07 | 16 | 0.0000160237 | 2.1929e-7 | 2.1929e-7 | dry-run 25, unset 5 | 14 | 12 |
| Lamarck | 79 | 0 | 0 | 66.65 | 11 | 0.0000236784 | 3.55275e-7 | 3.55275e-7 | dry-run 68, unset 11 | 2 | 1 |
| Ockham | 32 | 0 | 0 | 27.09 | 3 | 0.0000179837 | 6.63903e-7 | 6.63903e-7 | dry-run 27, unset 5 | 1 | 0 |
| discovery | 41 | 0 | 0 | 46.25 | 0 | 0 | 0 | 0 | dry-run 31, unset 10 | 41 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 45 | 5.01 |
| actualsValidation | 38 | 0.72 |
| fxDaily | 33 | 1.83 |
| quality | 41 | 38.39 |
| snapshot | 34 | 7.82 |
| validation | 37 | 191.92 |

## other

Coverage: 991 rows, 2026-11-27T16:56:36.000Z → 2026-12-06T01:04:45.000Z, 8.3 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 35 | 0 | 0 | 50.96 | 12 | 0.000013837 | 2.71506e-7 | 2.71506e-7 | unset 35 | 23 | 7 |
| learn | 141 | 0 | 1 | 186.81 | 17 | 0 | 0 | 0 | unset 141 | 9 | 17 |
| sampler | 204 | 61 | 0 | 405.04 | 177 | 0 | 0 | 0 | unset 204 | 21 | 177 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| data | 2 | 191.69 |
| easy | 249 | 373.52 |
| industry | 37 | 23.31 |
| location | 25 | 16.17 |
| scorer | 265 | 196.19 |
| worldUncertaintyIndex | 33 | 0.13 |

## rocket

Coverage: 1533 rows, 2026-11-27T17:02:08.000Z → 2026-12-06T03:37:24.000Z, 8.4 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 361 | 0 | 1 | 538.60 | 15 | 0 | 0 | 0 | dry-run 307, unset 54 | 24 | 15 |
| sampler | 1005 | 51 | 6 | 1240.87 | 896 | 0 | 0 | 0 | dry-run 819, fallback-no-table 1, unset 185 | 83 | 896 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 167 | 195.96 |

## sloth

Coverage: 2489 rows, 2026-11-27T17:03:58.000Z → 2026-12-06T04:51:44.000Z, 8.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 77 | 0 | 0 | 44.16 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 52, unset 10 | 15 | 0 |
| Forests | 357 | 0 | 0 | 326.51 | 194 | 0.00322456 | 0.00000987575 | 0.00000987575 | dry-run 58, fallback-ineligible 230, unset 69 | 6 | 11 |
| IntelligentDesign | 75 | 0 | 1 | 166.32 | 27 | 0.0000459409 | 2.76223e-7 | 2.7786e-7 | dry-run 13, fallback-ineligible 52, unset 10 | 47 | 9 |
| Lamarck | 165 | 0 | 0 | 152.07 | 14 | 0.000152456 | 0.00000100253 | 0.00000100253 | dry-run 34, fallback-ineligible 102, unset 29 | 7 | 0 |
| Ockham | 84 | 0 | 1 | 73.84 | 23 | 0.000163447 | 0.00000221362 | 0.0000022163 | dry-run 14, fallback-ineligible 55, unset 15 | 1 | 3 |
| discovery | 88 | 0 | 0 | 96.91 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 61, unset 15 | 88 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 402 | 7 | 4 | 517.58 | 349 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 265, unset 70 | 32 | 349 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 75 | 15.02 |
| exchange | 81 | 20.97 |
| fx | 76 | 27.70 |
| industry | 74 | 47.49 |
| location | 84 | 54.33 |
| team | 232 | 273.48 |
| team-ID | 75 | 50.16 |
| team-backprop | 71 | 11.55 |
| team-discovery | 88 | 32.98 |
| team-forests | 77 | 0.31 |
| team-lamarck | 74 | 56.81 |
| team-ockham | 72 | 0.28 |
| team-terminal | 83 | 5.64 |
