# Producer return (producer-return-v1)

Generated: 2026-12-10T09:20:07.000Z | GRQ version: 1.2.141 | Window: 28 days | Half-life: 7 days

Coverage: 8177 rows, 2026-11-27T16:56:36.000Z → 2026-12-10T08:32:18.000Z, 12.6 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-10T08:32:18.000Z | 4661 | 0.03 | 0.996717 |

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
| Forests | 4 | 40 | 86 |
| Ockham | 1 | 10 | 27 |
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

Follow: not eligible: 12.6 days of ledger coverage (minimum 14)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 12.6 days of ledger coverage (minimum 14)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 837 rows, 2026-11-27T17:45:00.000Z → 2026-12-10T00:22:28.000Z, 12.3 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 69 | 0 | 0 | 41.36 | 0 | 0 | 47 | 0 | 0 | 0 | dry-run 66, unset 3 | 22 | 0 |
| Forests | 159 | 1 | 1 | 136.75 | 51 | 0 | 104 | 0.000871049 | 0.0000063697 | 0.00000638717 | dry-run 147, unset 12 | 2 | 2 |
| IntelligentDesign | 51 | 0 | 0 | 125.18 | 26 | 0 | 0 | 0.000204352 | 0.00000163252 | 0.00000163252 | dry-run 46, unset 5 | 25 | 19 |
| Lamarck | 105 | 0 | 0 | 88.67 | 12 | 0 | 91 | 0.0000360192 | 4.06216e-7 | 4.06216e-7 | dry-run 94, unset 11 | 2 | 1 |
| Ockham | 53 | 0 | 0 | 44.50 | 3 | 0 | 49 | 0.0000179837 | 4.04155e-7 | 4.04155e-7 | dry-run 48, unset 5 | 1 | 0 |
| discovery | 58 | 0 | 0 | 65.02 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 48, unset 10 | 58 | 0 |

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

Coverage: 1431 rows, 2026-11-27T16:56:36.000Z → 2026-12-10T07:40:50.000Z, 12.6 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 44 | 0 | 0 | 65.87 | 13 | 0 | 0 | 0.000013837 | 2.10078e-7 | 2.10078e-7 | unset 44 | 31 | 8 |
| learn | 217 | 0 | 1 | 275.23 | 20 | 0 | 187 | 0 | 0 | 0 | unset 217 | 9 | 20 |
| sampler | 268 | 84 | 1 | 577.54 | 233 | 0 | 5 | 0 | 0 | 0 | unset 268 | 25 | 233 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| data | 3 | 287.53 |
| easy | 381 | 571.48 |
| industry | 47 | 29.73 |
| location | 29 | 18.80 |
| scorer | 399 | 296.30 |
| worldUncertaintyIndex | 43 | 0.18 |

## rocket

Coverage: 2251 rows, 2026-11-27T17:02:08.000Z → 2026-12-10T07:45:04.000Z, 12.6 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 555 | 0 | 1 | 818.97 | 17 | 0 | 513 | 0 | 0 | 0 | dry-run 500, fallback-no-table 1, unset 54 | 24 | 17 |
| sampler | 1445 | 102 | 7 | 1868.41 | 1330 | 0 | 22 | 0 | 0 | 0 | dry-run 1259, fallback-no-table 1, unset 185 | 83 | 1330 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 251 | 294.78 |

## sloth

Coverage: 3658 rows, 2026-11-27T17:03:58.000Z → 2026-12-10T08:32:18.000Z, 12.6 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 104 | 0 | 0 | 60.33 | 0 | 0 | 80 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 79, unset 10 | 24 | 0 |
| Forests | 537 | 0 | 0 | 473.04 | 198 | 0 | 333 | 0.00324744 | 0.00000686506 | 0.00000686506 | dry-run 58, fallback-ineligible 410, unset 69 | 6 | 11 |
| IntelligentDesign | 112 | 0 | 1 | 241.76 | 29 | 0 | 0 | 0.000046048 | 1.90469e-7 | 1.91548e-7 | dry-run 13, fallback-ineligible 89, unset 10 | 82 | 10 |
| Lamarck | 227 | 0 | 0 | 203.62 | 15 | 0 | 205 | 0.000153761 | 7.55137e-7 | 7.55137e-7 | dry-run 34, fallback-ineligible 164, unset 29 | 7 | 0 |
| Ockham | 115 | 0 | 1 | 99.65 | 28 | 0 | 85 | 0.000178014 | 0.00000178631 | 0.00000179054 | dry-run 14, fallback-ineligible 86, unset 15 | 1 | 3 |
| discovery | 118 | 0 | 0 | 129.58 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 91, unset 15 | 118 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 607 | 18 | 4 | 826.37 | 548 | 0 | 20 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 470, unset 70 | 34 | 548 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 125 | 24.96 |
| exchange | 115 | 29.13 |
| fx | 117 | 42.90 |
| industry | 113 | 72.14 |
| location | 128 | 82.97 |
| team | 352 | 414.65 |
| team-ID | 119 | 81.94 |
| team-backprop | 112 | 17.94 |
| team-discovery | 120 | 46.68 |
| team-forests | 123 | 0.50 |
| team-lamarck | 110 | 85.97 |
| team-ockham | 105 | 0.42 |
| team-terminal | 120 | 8.07 |
