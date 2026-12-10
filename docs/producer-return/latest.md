# Producer return (producer-return-v1)

Generated: 2026-12-10T03:17:25.000Z | GRQ version: 1.2.139 | Window: 28 days | Half-life: 7 days

Coverage: 8020 rows, 2026-11-27T16:56:36.000Z → 2026-12-10T02:07:17.000Z, 12.4 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-10T00:53:01.000Z | 4575 | 0.10 | 0.99012 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 5 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 16 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 50 |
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

Follow: not eligible: 12.3 days of ledger coverage (minimum 14)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 12.3 days of ledger coverage (minimum 14)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 12.4 days of ledger coverage (minimum 14)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 837 rows, 2026-11-27T17:45:00.000Z → 2026-12-10T00:22:28.000Z, 12.3 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 69 | 0 | 0 | 41.36 | 0 | 0 | 0 | 0 | dry-run 66, unset 3 | 22 | 0 |
| Forests | 159 | 1 | 1 | 136.75 | 51 | 0.000871049 | 0.0000063697 | 0.00000638694 | dry-run 147, unset 12 | 2 | 2 |
| IntelligentDesign | 51 | 0 | 0 | 125.18 | 26 | 0.000204352 | 0.00000163252 | 0.00000163252 | dry-run 46, unset 5 | 25 | 19 |
| Lamarck | 105 | 0 | 0 | 88.67 | 12 | 0.0000360192 | 4.06216e-7 | 4.06216e-7 | dry-run 94, unset 11 | 2 | 1 |
| Ockham | 53 | 0 | 0 | 44.50 | 3 | 0.0000179837 | 4.04155e-7 | 4.04155e-7 | dry-run 48, unset 5 | 1 | 0 |
| discovery | 58 | 0 | 0 | 65.02 | 0 | 0 | 0 | 0 | dry-run 48, unset 10 | 58 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 62 | 6.30 |
| actualsValidation | 55 | 1.63 |
| fxDaily | 53 | 2.84 |
| quality | 61 | 50.76 |
| snapshot | 54 | 13.34 |
| validation | 57 | 294.39 |

## other

Coverage: 1401 rows, 2026-11-27T16:56:36.000Z → 2026-12-09T23:16:32.000Z, 12.3 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 44 | 0 | 0 | 65.87 | 13 | 0.000013837 | 2.10078e-7 | 2.10078e-7 | unset 44 | 31 | 8 |
| learn | 217 | 0 | 1 | 275.23 | 20 | 0 | 0 | 0 | unset 217 | 9 | 20 |
| sampler | 264 | 84 | 1 | 570.71 | 229 | 0 | 0 | 0 | unset 264 | 25 | 229 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| data | 3 | 287.53 |
| easy | 369 | 553.51 |
| industry | 46 | 29.09 |
| location | 28 | 18.15 |
| scorer | 388 | 287.68 |
| worldUncertaintyIndex | 42 | 0.17 |

## rocket

Coverage: 2196 rows, 2026-11-27T17:02:08.000Z → 2026-12-10T00:53:01.000Z, 12.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 543 | 0 | 1 | 802.65 | 17 | 0 | 0 | 0 | dry-run 488, fallback-no-table 1, unset 54 | 24 | 17 |
| sampler | 1409 | 102 | 7 | 1815.04 | 1294 | 0 | 0 | 0 | dry-run 1223, fallback-no-table 1, unset 185 | 83 | 1294 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 244 | 286.62 |

## sloth

Coverage: 3586 rows, 2026-11-27T17:03:58.000Z → 2026-12-10T02:07:17.000Z, 12.4 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 101 | 0 | 0 | 58.35 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 76, unset 10 | 22 | 0 |
| Forests | 525 | 0 | 0 | 463.52 | 198 | 0.00324744 | 0.00000700608 | 0.00000700608 | dry-run 58, fallback-ineligible 398, unset 69 | 6 | 11 |
| IntelligentDesign | 111 | 0 | 1 | 239.24 | 29 | 0.000046048 | 1.92477e-7 | 1.93559e-7 | dry-run 13, fallback-ineligible 88, unset 10 | 81 | 10 |
| Lamarck | 225 | 0 | 0 | 201.94 | 15 | 0.000153761 | 7.61433e-7 | 7.61433e-7 | dry-run 34, fallback-ineligible 162, unset 29 | 7 | 0 |
| Ockham | 113 | 0 | 1 | 98.05 | 26 | 0.000171058 | 0.00000174457 | 0.0000017486 | dry-run 14, fallback-ineligible 84, unset 15 | 1 | 3 |
| discovery | 116 | 0 | 0 | 127.44 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 89, unset 15 | 116 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 595 | 18 | 4 | 808.03 | 537 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 458, unset 70 | 33 | 537 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 123 | 24.55 |
| exchange | 110 | 27.88 |
| fx | 116 | 42.48 |
| industry | 113 | 72.14 |
| location | 127 | 82.32 |
| team | 348 | 410.12 |
| team-ID | 114 | 78.91 |
| team-backprop | 106 | 17.11 |
| team-discovery | 119 | 46.14 |
| team-forests | 120 | 0.49 |
| team-lamarck | 108 | 84.30 |
| team-ockham | 101 | 0.40 |
| team-terminal | 116 | 7.88 |
