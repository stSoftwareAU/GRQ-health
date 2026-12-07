# Producer return (producer-return-v1)

Generated: 2026-12-07T06:35:07.000Z | GRQ version: 1.2.129 | Window: 28 days | Half-life: 7 days

Coverage: 6244 rows, 2026-11-27T16:56:36.000Z → 2026-12-07T04:17:46.000Z, 9.5 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-07T04:13:13.000Z | 3560 | 0.10 | 0.99029 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 17 |
| Lamarck | 2 | 20 | 6 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 50 |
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

Follow: not eligible: 9.3 days of ledger coverage (minimum 14); 4 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 9.4 days of ledger coverage (minimum 14); 4 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 9.5 days of ledger coverage (minimum 14); 4 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 638 rows, 2026-11-27T17:45:00.000Z → 2026-12-07T01:43:08.000Z, 9.3 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 50 | 0 | 0 | 29.91 | 0 | 0 | 0 | 0 | dry-run 47, unset 3 | 13 | 0 |
| Forests | 121 | 0 | 1 | 106.21 | 51 | 0.000871049 | 0.00000820141 | 0.00000822595 | dry-run 109, unset 12 | 2 | 2 |
| IntelligentDesign | 37 | 0 | 0 | 88.40 | 21 | 0.000204352 | 0.00000231172 | 0.00000231172 | dry-run 32, unset 5 | 16 | 14 |
| Lamarck | 86 | 0 | 0 | 72.39 | 11 | 0.0000236784 | 3.27078e-7 | 3.27078e-7 | dry-run 75, unset 11 | 2 | 1 |
| Ockham | 39 | 0 | 0 | 32.83 | 3 | 0.0000179837 | 5.47763e-7 | 5.47763e-7 | dry-run 34, unset 5 | 1 | 0 |
| discovery | 43 | 0 | 0 | 48.58 | 0 | 0 | 0 | 0 | dry-run 33, unset 10 | 43 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 52 | 5.44 |
| actualsValidation | 44 | 0.82 |
| fxDaily | 38 | 2.10 |
| quality | 46 | 41.52 |
| snapshot | 40 | 9.98 |
| validation | 42 | 215.55 |

## other

Coverage: 1108 rows, 2026-11-27T16:56:36.000Z → 2026-12-07T02:26:26.000Z, 9.4 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 39 | 0 | 0 | 55.27 | 12 | 0.000013837 | 2.50371e-7 | 2.50371e-7 | unset 39 | 27 | 7 |
| learn | 161 | 0 | 1 | 210.74 | 20 | 0 | 0 | 0 | unset 161 | 9 | 20 |
| sampler | 221 | 71 | 1 | 447.76 | 191 | 0 | 0 | 0 | unset 221 | 21 | 191 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| data | 2 | 191.69 |
| easy | 285 | 427.47 |
| industry | 39 | 24.60 |
| location | 27 | 17.49 |
| scorer | 297 | 220.72 |
| worldUncertaintyIndex | 37 | 0.15 |

## rocket

Coverage: 1716 rows, 2026-11-27T17:02:08.000Z → 2026-12-07T03:17:17.000Z, 9.4 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 413 | 0 | 1 | 615.58 | 17 | 0 | 0 | 0 | dry-run 359, unset 54 | 24 | 17 |
| sampler | 1115 | 69 | 7 | 1387.32 | 1004 | 0 | 0 | 0 | dry-run 929, fallback-no-table 1, unset 185 | 83 | 1004 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 188 | 220.48 |

## sloth

Coverage: 2782 rows, 2026-11-27T17:03:58.000Z → 2026-12-07T04:17:46.000Z, 9.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 86 | 0 | 0 | 48.20 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 61, unset 10 | 15 | 0 |
| Forests | 395 | 0 | 0 | 357.93 | 198 | 0.00324744 | 0.00000907295 | 0.00000907295 | dry-run 58, fallback-ineligible 268, unset 69 | 6 | 11 |
| IntelligentDesign | 83 | 0 | 1 | 181.89 | 27 | 0.0000459409 | 2.52581e-7 | 2.54095e-7 | dry-run 13, fallback-ineligible 60, unset 10 | 55 | 9 |
| Lamarck | 179 | 0 | 0 | 163.90 | 14 | 0.000152456 | 9.30201e-7 | 9.30201e-7 | dry-run 34, fallback-ineligible 116, unset 29 | 7 | 0 |
| Ockham | 97 | 0 | 1 | 84.56 | 23 | 0.000163447 | 0.00000193294 | 0.0000019359 | dry-run 14, fallback-ineligible 68, unset 15 | 1 | 3 |
| discovery | 97 | 0 | 0 | 106.65 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 70, unset 15 | 97 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 455 | 13 | 4 | 593.87 | 401 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 318, unset 70 | 32 | 401 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 91 | 18.12 |
| exchange | 89 | 22.73 |
| fx | 86 | 31.46 |
| industry | 86 | 55.19 |
| location | 99 | 64.06 |
| team | 262 | 308.94 |
| team-ID | 85 | 57.42 |
| team-backprop | 78 | 12.55 |
| team-discovery | 96 | 36.28 |
| team-forests | 90 | 0.36 |
| team-lamarck | 80 | 61.60 |
| team-ockham | 79 | 0.30 |
| team-terminal | 90 | 6.08 |
