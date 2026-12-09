# Producer return (producer-return-v1)

Generated: 2026-12-09T07:34:04.000Z | GRQ version: 1.2.136 | Window: 28 days | Half-life: 7 days

Coverage: 7510 rows, 2026-11-27T16:56:36.000Z → 2026-12-09T06:16:43.000Z, 11.6 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-09T06:16:43.000Z | 4289 | 0.05 | 0.994695 |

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

Follow: not eligible: 11.4 days of ledger coverage (minimum 14); 6 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 11.5 days of ledger coverage (minimum 14); 6 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 11.6 days of ledger coverage (minimum 14); 6 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 769 rows, 2026-11-27T17:45:00.000Z → 2026-12-09T02:18:31.000Z, 11.4 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 65 | 0 | 0 | 38.89 | 0 | 0 | 0 | 0 | dry-run 62, unset 3 | 20 | 0 |
| Forests | 145 | 0 | 1 | 125.99 | 51 | 0.000871049 | 0.00000691352 | 0.00000693313 | dry-run 133, unset 12 | 2 | 2 |
| IntelligentDesign | 46 | 0 | 0 | 112.42 | 23 | 0.000204352 | 0.00000181774 | 0.00000181774 | dry-run 41, unset 5 | 23 | 16 |
| Lamarck | 100 | 0 | 0 | 84.41 | 12 | 0.0000360192 | 4.26727e-7 | 4.26727e-7 | dry-run 89, unset 11 | 2 | 1 |
| Ockham | 50 | 0 | 0 | 41.95 | 3 | 0.0000179837 | 4.28718e-7 | 4.28718e-7 | dry-run 45, unset 5 | 1 | 0 |
| discovery | 52 | 0 | 0 | 58.33 | 0 | 0 | 0 | 0 | dry-run 42, unset 10 | 52 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 58 | 5.54 |
| actualsValidation | 50 | 1.02 |
| fxDaily | 49 | 2.59 |
| quality | 54 | 45.89 |
| snapshot | 47 | 11.53 |
| validation | 53 | 274.50 |

## other

Coverage: 1326 rows, 2026-11-27T16:56:36.000Z → 2026-12-09T05:38:39.000Z, 11.5 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 44 | 0 | 0 | 65.87 | 13 | 0.000013837 | 2.10078e-7 | 2.10078e-7 | unset 44 | 31 | 8 |
| learn | 203 | 0 | 1 | 258.67 | 20 | 0 | 0 | 0 | unset 203 | 9 | 20 |
| sampler | 250 | 84 | 1 | 530.42 | 218 | 0 | 0 | 0 | unset 250 | 23 | 218 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| data | 2 | 191.69 |
| easy | 345 | 517.50 |
| industry | 46 | 29.09 |
| location | 27 | 17.49 |
| scorer | 369 | 270.80 |
| worldUncertaintyIndex | 40 | 0.16 |

## rocket

Coverage: 2071 rows, 2026-11-27T17:02:08.000Z → 2026-12-09T05:51:27.000Z, 11.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 508 | 0 | 1 | 752.64 | 17 | 0 | 0 | 0 | dry-run 453, fallback-no-table 1, unset 54 | 24 | 17 |
| sampler | 1333 | 102 | 7 | 1700.02 | 1219 | 0 | 0 | 0 | dry-run 1147, fallback-no-table 1, unset 185 | 83 | 1219 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 230 | 270.12 |

## sloth

Coverage: 3344 rows, 2026-11-27T17:03:58.000Z → 2026-12-09T06:16:43.000Z, 11.6 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 101 | 0 | 0 | 58.35 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 76, unset 10 | 22 | 0 |
| Forests | 486 | 0 | 0 | 431.72 | 198 | 0.00324744 | 0.00000752212 | 0.00000752212 | dry-run 58, fallback-ineligible 359, unset 69 | 6 | 11 |
| IntelligentDesign | 101 | 0 | 1 | 217.39 | 28 | 0.0000459409 | 2.11332e-7 | 2.1258e-7 | dry-run 13, fallback-ineligible 78, unset 10 | 72 | 10 |
| Lamarck | 211 | 0 | 0 | 190.26 | 14 | 0.000152456 | 8.01294e-7 | 8.01294e-7 | dry-run 34, fallback-ineligible 148, unset 29 | 7 | 0 |
| Ockham | 108 | 0 | 1 | 93.78 | 25 | 0.000170338 | 0.00000181632 | 0.00000182025 | dry-run 14, fallback-ineligible 79, unset 15 | 1 | 3 |
| discovery | 109 | 0 | 0 | 120.01 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 82, unset 15 | 109 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 555 | 18 | 4 | 746.48 | 499 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 418, unset 70 | 32 | 499 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 112 | 22.34 |
| exchange | 103 | 26.52 |
| fx | 103 | 38.01 |
| industry | 105 | 67.30 |
| location | 112 | 72.50 |
| team | 321 | 378.31 |
| team-ID | 107 | 73.51 |
| team-backprop | 105 | 17.03 |
| team-discovery | 112 | 42.92 |
| team-forests | 110 | 0.44 |
| team-lamarck | 98 | 76.11 |
| team-ockham | 96 | 0.38 |
| team-terminal | 110 | 7.54 |
