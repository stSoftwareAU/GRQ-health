# Producer return (producer-return-v1)

Generated: 2026-12-09T20:41:00.000Z | GRQ version: 1.2.138 | Window: 28 days | Half-life: 7 days

Coverage: 7854 rows, 2026-11-27T16:56:36.000Z → 2026-12-09T19:13:29.000Z, 12.1 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-09T19:13:29.000Z | 4476 | 0.06 | 0.994 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 17 |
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

Follow: not eligible: 11.9 days of ledger coverage (minimum 14); 6 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 12.1 days of ledger coverage (minimum 14); 6 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 12.1 days of ledger coverage (minimum 14); 6 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 819 rows, 2026-11-27T17:45:00.000Z → 2026-12-09T15:44:40.000Z, 11.9 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 69 | 0 | 0 | 41.36 | 0 | 0 | 0 | 0 | dry-run 66, unset 3 | 22 | 0 |
| Forests | 157 | 1 | 1 | 135.13 | 51 | 0.000871049 | 0.00000644613 | 0.00000646361 | dry-run 145, unset 12 | 2 | 2 |
| IntelligentDesign | 48 | 0 | 0 | 116.45 | 24 | 0.000204352 | 0.00000175488 | 0.00000175488 | dry-run 43, unset 5 | 24 | 17 |
| Lamarck | 105 | 0 | 0 | 88.67 | 12 | 0.0000360192 | 4.06216e-7 | 4.06216e-7 | dry-run 94, unset 11 | 2 | 1 |
| Ockham | 53 | 0 | 0 | 44.50 | 3 | 0.0000179837 | 4.04155e-7 | 4.04155e-7 | dry-run 48, unset 5 | 1 | 0 |
| discovery | 55 | 0 | 0 | 61.71 | 0 | 0 | 0 | 0 | dry-run 45, unset 10 | 55 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 62 | 6.30 |
| actualsValidation | 53 | 1.41 |
| fxDaily | 52 | 2.63 |
| quality | 59 | 47.22 |
| snapshot | 51 | 12.71 |
| validation | 55 | 286.42 |

## other

Coverage: 1365 rows, 2026-11-27T16:56:36.000Z → 2026-12-09T14:08:07.000Z, 11.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 44 | 0 | 0 | 65.87 | 13 | 0.000013837 | 2.10078e-7 | 2.10078e-7 | unset 44 | 31 | 8 |
| learn | 210 | 0 | 1 | 266.81 | 20 | 0 | 0 | 0 | unset 210 | 9 | 20 |
| sampler | 257 | 84 | 1 | 552.07 | 223 | 0 | 0 | 0 | unset 257 | 24 | 223 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| data | 3 | 287.53 |
| easy | 357 | 535.50 |
| industry | 46 | 29.09 |
| location | 28 | 18.15 |
| scorer | 379 | 278.90 |
| worldUncertaintyIndex | 41 | 0.17 |

## rocket

Coverage: 2150 rows, 2026-11-27T17:02:08.000Z → 2026-12-09T18:32:31.000Z, 12.1 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 528 | 0 | 1 | 780.77 | 17 | 0 | 0 | 0 | dry-run 473, fallback-no-table 1, unset 54 | 24 | 17 |
| sampler | 1378 | 102 | 7 | 1767.68 | 1264 | 0 | 0 | 0 | dry-run 1192, fallback-no-table 1, unset 185 | 83 | 1264 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 244 | 286.62 |

## sloth

Coverage: 3520 rows, 2026-11-27T17:03:58.000Z → 2026-12-09T19:13:29.000Z, 12.1 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 101 | 0 | 0 | 58.35 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 76, unset 10 | 22 | 0 |
| Forests | 514 | 0 | 0 | 454.41 | 198 | 0.00324744 | 0.00000714651 | 0.00000714651 | dry-run 58, fallback-ineligible 387, unset 69 | 6 | 11 |
| IntelligentDesign | 108 | 0 | 1 | 232.34 | 29 | 0.000046048 | 1.98193e-7 | 1.99325e-7 | dry-run 13, fallback-ineligible 85, unset 10 | 78 | 10 |
| Lamarck | 222 | 0 | 0 | 199.53 | 15 | 0.000153761 | 7.70625e-7 | 7.70625e-7 | dry-run 34, fallback-ineligible 159, unset 29 | 7 | 0 |
| Ockham | 113 | 0 | 1 | 98.05 | 26 | 0.000171058 | 0.00000174457 | 0.00000174848 | dry-run 14, fallback-ineligible 84, unset 15 | 1 | 3 |
| discovery | 112 | 0 | 0 | 123.20 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 85, unset 15 | 112 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 585 | 18 | 4 | 791.98 | 528 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 448, unset 70 | 33 | 528 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 121 | 24.08 |
| exchange | 108 | 27.60 |
| fx | 112 | 40.89 |
| industry | 111 | 70.94 |
| location | 122 | 79.09 |
| team | 340 | 400.74 |
| team-ID | 113 | 78.10 |
| team-backprop | 106 | 17.11 |
| team-discovery | 118 | 45.50 |
| team-forests | 116 | 0.47 |
| team-lamarck | 104 | 81.04 |
| team-ockham | 100 | 0.39 |
| team-terminal | 115 | 7.84 |
