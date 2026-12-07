# Producer return (producer-return-v1)

Generated: 2026-12-07T00:09:42.000Z | GRQ version: 1.2.129 | Window: 28 days | Half-life: 7 days

Coverage: 6071 rows, 2026-11-27T16:56:36.000Z → 2026-12-06T22:45:56.000Z, 9.2 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-06T22:45:56.000Z | 3468 | 0.06 | 0.994256 |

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
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 60 |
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
| Forests | 4 | 40 | 89 |
| Ockham | 1 | 10 | 24 |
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

Follow: not eligible: 8.9 days of ledger coverage (minimum 14); 4 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 9.2 days of ledger coverage (minimum 14); 4 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 9.2 days of ledger coverage (minimum 14); 4 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 616 rows, 2026-11-27T17:45:00.000Z → 2026-12-06T16:04:00.000Z, 8.9 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 49 | 0 | 0 | 29.60 | 0 | 0 | 0 | 0 | dry-run 46, unset 3 | 13 | 0 |
| Forests | 115 | 0 | 1 | 101.21 | 49 | 0.00084405 | 0.0000083392 | 0.00000836499 | dry-run 103, unset 12 | 2 | 2 |
| IntelligentDesign | 35 | 0 | 0 | 85.46 | 19 | 0.0000170863 | 1.99929e-7 | 1.99929e-7 | dry-run 30, unset 5 | 16 | 14 |
| Lamarck | 85 | 0 | 0 | 71.59 | 11 | 0.0000236784 | 3.30757e-7 | 3.30757e-7 | dry-run 74, unset 11 | 2 | 1 |
| Ockham | 37 | 0 | 0 | 31.17 | 3 | 0.0000179837 | 5.76954e-7 | 5.76954e-7 | dry-run 32, unset 5 | 1 | 0 |
| discovery | 42 | 0 | 0 | 47.47 | 0 | 0 | 0 | 0 | dry-run 32, unset 10 | 42 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 49 | 5.36 |
| actualsValidation | 43 | 0.81 |
| fxDaily | 35 | 1.87 |
| quality | 45 | 38.44 |
| snapshot | 40 | 9.98 |
| validation | 41 | 212.11 |

## other

Coverage: 1079 rows, 2026-11-27T16:56:36.000Z → 2026-12-06T21:58:07.000Z, 9.2 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 39 | 0 | 0 | 55.27 | 12 | 0.000013837 | 2.50371e-7 | 2.50371e-7 | unset 39 | 27 | 7 |
| learn | 155 | 0 | 1 | 203.28 | 17 | 0 | 0 | 0 | unset 155 | 9 | 17 |
| sampler | 221 | 71 | 1 | 447.76 | 191 | 0 | 0 | 0 | unset 221 | 21 | 191 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| data | 2 | 191.69 |
| easy | 273 | 409.47 |
| industry | 39 | 24.60 |
| location | 27 | 17.49 |
| scorer | 286 | 212.37 |
| worldUncertaintyIndex | 37 | 0.15 |

## rocket

Coverage: 1666 rows, 2026-11-27T17:02:08.000Z → 2026-12-06T22:45:56.000Z, 9.2 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 397 | 0 | 1 | 592.51 | 16 | 0 | 0 | 0 | dry-run 343, unset 54 | 24 | 16 |
| sampler | 1088 | 62 | 7 | 1349.04 | 977 | 0 | 0 | 0 | dry-run 902, fallback-no-table 1, unset 185 | 83 | 977 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 181 | 212.35 |

## sloth

Coverage: 2710 rows, 2026-11-27T17:03:58.000Z → 2026-12-06T22:10:36.000Z, 9.2 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 85 | 0 | 0 | 47.70 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 60, unset 10 | 15 | 0 |
| Forests | 385 | 0 | 0 | 349.84 | 198 | 0.00324744 | 0.00000928265 | 0.00000928265 | dry-run 58, fallback-ineligible 258, unset 69 | 6 | 11 |
| IntelligentDesign | 82 | 0 | 1 | 179.22 | 27 | 0.0000459409 | 2.56332e-7 | 2.57858e-7 | dry-run 13, fallback-ineligible 59, unset 10 | 54 | 9 |
| Lamarck | 174 | 0 | 0 | 159.77 | 14 | 0.000152456 | 9.54249e-7 | 9.54249e-7 | dry-run 34, fallback-ineligible 111, unset 29 | 7 | 0 |
| Ockham | 93 | 0 | 1 | 81.32 | 23 | 0.000163447 | 0.00000201003 | 0.000002013 | dry-run 14, fallback-ineligible 64, unset 15 | 1 | 3 |
| discovery | 94 | 0 | 0 | 103.41 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 67, unset 15 | 94 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 445 | 9 | 4 | 579.68 | 392 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 308, unset 70 | 32 | 392 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 86 | 17.15 |
| exchange | 88 | 22.42 |
| fx | 83 | 30.16 |
| industry | 84 | 53.90 |
| location | 95 | 61.45 |
| team | 252 | 296.92 |
| team-ID | 83 | 55.94 |
| team-backprop | 75 | 12.01 |
| team-discovery | 94 | 35.39 |
| team-forests | 87 | 0.35 |
| team-lamarck | 79 | 60.82 |
| team-ockham | 78 | 0.30 |
| team-terminal | 89 | 6.02 |
