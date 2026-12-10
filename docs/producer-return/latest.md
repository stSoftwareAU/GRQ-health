# Producer return (producer-return-v1)

Generated: 2026-12-10T15:45:58.000Z | GRQ version: 1.2.142 | Window: 28 days | Half-life: 7 days

Coverage: 8335 rows, 2026-11-27T16:56:36.000Z → 2026-12-10T14:19:53.000Z, 12.9 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-10T14:19:53.000Z | 4762 | 0.06 | 0.994098 |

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

Follow: not eligible: 12.6 days of ledger coverage (minimum 14)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 12.9 days of ledger coverage (minimum 14)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 12.8 days of ledger coverage (minimum 14)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 860 rows, 2026-11-27T17:45:00.000Z → 2026-12-10T08:05:23.000Z, 12.6 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 70 | 0 | 0 | 42.17 | 0 | 0 | 47 | 0 | 0 | 0 | dry-run 67, unset 3 | 23 | 0 |
| Forests | 165 | 1 | 1 | 141.56 | 51 | 0 | 110 | 0.000871049 | 0.00000615308 | 0.00000616955 | dry-run 153, unset 12 | 2 | 2 |
| IntelligentDesign | 52 | 0 | 0 | 128.02 | 26 | 0 | 0 | 0.000204352 | 0.00000159626 | 0.00000159626 | dry-run 47, unset 5 | 26 | 19 |
| Lamarck | 106 | 0 | 0 | 89.49 | 12 | 0 | 92 | 0.0000360192 | 4.02493e-7 | 4.02493e-7 | dry-run 95, unset 11 | 2 | 1 |
| Ockham | 56 | 0 | 0 | 45.61 | 3 | 0 | 52 | 0.0000179837 | 3.94268e-7 | 3.94268e-7 | dry-run 51, unset 5 | 1 | 0 |
| discovery | 59 | 0 | 0 | 66.11 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 49, unset 10 | 59 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 63 | 6.67 |
| actualsValidation | 56 | 1.75 |
| fxDaily | 54 | 2.85 |
| quality | 62 | 50.78 |
| snapshot | 57 | 13.72 |
| validation | 60 | 311.74 |

## other

Coverage: 1450 rows, 2026-11-27T16:56:36.000Z → 2026-12-10T13:15:05.000Z, 12.8 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 45 | 0 | 0 | 65.90 | 13 | 0 | 0 | 0.000013837 | 2.09954e-7 | 2.09954e-7 | unset 45 | 32 | 8 |
| learn | 225 | 0 | 1 | 283.91 | 20 | 0 | 195 | 0 | 0 | 0 | unset 225 | 9 | 20 |
| sampler | 273 | 84 | 1 | 591.12 | 238 | 0 | 5 | 0 | 0 | 0 | unset 273 | 25 | 238 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| data | 3 | 287.53 |
| easy | 381 | 571.48 |
| industry | 49 | 30.96 |
| location | 31 | 20.07 |
| scorer | 399 | 296.30 |
| worldUncertaintyIndex | 44 | 0.19 |

## rocket

Coverage: 2298 rows, 2026-11-27T17:02:08.000Z → 2026-12-10T14:19:53.000Z, 12.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 566 | 0 | 1 | 835.24 | 17 | 0 | 524 | 0 | 0 | 0 | dry-run 511, fallback-no-table 1, unset 54 | 24 | 17 |
| sampler | 1474 | 102 | 7 | 1910.92 | 1357 | 0 | 22 | 0 | 0 | 0 | dry-run 1288, fallback-no-table 1, unset 185 | 85 | 1357 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 258 | 303.00 |

## sloth

Coverage: 3727 rows, 2026-11-27T17:03:58.000Z → 2026-12-10T12:53:30.000Z, 12.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 108 | 0 | 0 | 62.75 | 0 | 0 | 82 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 83, unset 10 | 26 | 0 |
| Forests | 548 | 0 | 0 | 481.83 | 198 | 0 | 344 | 0.00324744 | 0.00000673977 | 0.00000673977 | dry-run 58, fallback-ineligible 421, unset 69 | 6 | 11 |
| IntelligentDesign | 113 | 0 | 1 | 243.37 | 30 | 0 | 0 | 0.0000464005 | 1.90657e-7 | 1.91744e-7 | dry-run 13, fallback-ineligible 90, unset 10 | 82 | 10 |
| Lamarck | 228 | 0 | 0 | 204.43 | 15 | 0 | 206 | 0.000153761 | 7.52157e-7 | 7.52157e-7 | dry-run 34, fallback-ineligible 165, unset 29 | 7 | 0 |
| Ockham | 119 | 0 | 1 | 101.59 | 30 | 0 | 87 | 0.000179844 | 0.00000177029 | 0.00000177452 | dry-run 14, fallback-ineligible 90, unset 15 | 1 | 3 |
| discovery | 121 | 0 | 0 | 132.82 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 94, unset 15 | 121 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 617 | 18 | 4 | 841.37 | 558 | 0 | 20 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 480, unset 70 | 34 | 558 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 126 | 25.15 |
| exchange | 115 | 29.13 |
| fx | 118 | 43.31 |
| industry | 115 | 73.42 |
| location | 132 | 85.58 |
| team | 364 | 429.73 |
| team-ID | 121 | 83.38 |
| team-backprop | 113 | 18.00 |
| team-discovery | 123 | 47.87 |
| team-forests | 125 | 0.50 |
| team-lamarck | 113 | 88.39 |
| team-ockham | 106 | 0.42 |
| team-terminal | 123 | 8.20 |
