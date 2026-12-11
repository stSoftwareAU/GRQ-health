# Producer return (producer-return-v1)

Generated: 2026-12-11T03:49:51.000Z | GRQ version: 1.2.144 | Window: 28 days | Half-life: 7 days

Coverage: 8654 rows, 2026-11-27T16:56:36.000Z → 2026-12-11T02:40:46.000Z, 13.4 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-11T02:40:46.000Z | 4946 | 0.05 | 0.995261 |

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

Follow: not eligible: 13.1 days of ledger coverage (minimum 14)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 13.4 days of ledger coverage (minimum 14)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 13.4 days of ledger coverage (minimum 14)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 879 rows, 2026-11-27T17:45:00.000Z → 2026-12-10T19:43:38.000Z, 13.1 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 70 | 0 | 0 | 42.17 | 0 | 0 | 47 | 0 | 0 | 0 | dry-run 67, unset 3 | 23 | 0 |
| Forests | 167 | 1 | 1 | 143.30 | 51 | 0 | 112 | 0.000871049 | 0.00000607864 | 0.00000609503 | dry-run 155, unset 12 | 2 | 2 |
| IntelligentDesign | 54 | 0 | 0 | 130.79 | 26 | 0 | 0 | 0.000204352 | 0.00000156239 | 0.00000156239 | dry-run 49, unset 5 | 28 | 19 |
| Lamarck | 107 | 0 | 0 | 90.35 | 12 | 0 | 93 | 0.0000360192 | 3.98675e-7 | 3.98675e-7 | dry-run 96, unset 11 | 2 | 1 |
| Ockham | 56 | 0 | 0 | 45.61 | 3 | 0 | 52 | 0.0000179837 | 3.94268e-7 | 3.94268e-7 | dry-run 51, unset 5 | 1 | 0 |
| discovery | 62 | 0 | 0 | 69.33 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 52, unset 10 | 62 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 64 | 6.69 |
| actualsValidation | 59 | 2.10 |
| fxDaily | 55 | 2.87 |
| quality | 64 | 54.84 |
| snapshot | 57 | 13.72 |
| validation | 64 | 332.11 |

## other

Coverage: 1516 rows, 2026-11-27T16:56:36.000Z → 2026-12-11T01:49:55.000Z, 13.4 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 46 | 0 | 0 | 68.64 | 13 | 0 | 0 | 0.000013837 | 2.01599e-7 | 2.01599e-7 | unset 46 | 33 | 8 |
| learn | 239 | 0 | 1 | 299.97 | 21 | 0 | 208 | 0 | 0 | 0 | unset 239 | 9 | 21 |
| sampler | 279 | 84 | 1 | 605.26 | 243 | 0 | 5 | 0 | 0 | 0 | unset 279 | 26 | 243 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| data | 3 | 287.53 |
| easy | 405 | 607.50 |
| industry | 49 | 30.96 |
| location | 31 | 20.07 |
| scorer | 420 | 312.21 |
| worldUncertaintyIndex | 44 | 0.19 |

## rocket

Coverage: 2376 rows, 2026-11-27T17:02:08.000Z → 2026-12-11T02:40:46.000Z, 13.4 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 585 | 0 | 1 | 862.31 | 17 | 0 | 543 | 0 | 0 | 0 | dry-run 530, fallback-no-table 1, unset 54 | 24 | 17 |
| sampler | 1526 | 102 | 7 | 1984.29 | 1408 | 0 | 23 | 0 | 0 | 0 | dry-run 1340, fallback-no-table 1, unset 185 | 85 | 1408 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 265 | 311.17 |

## sloth

Coverage: 3883 rows, 2026-11-27T17:03:58.000Z → 2026-12-11T02:14:25.000Z, 13.4 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 113 | 0 | 0 | 65.48 | 0 | 0 | 86 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 88, unset 10 | 27 | 0 |
| Forests | 565 | 0 | 0 | 495.40 | 198 | 0 | 361 | 0.00324744 | 0.00000655516 | 0.00000655516 | dry-run 58, fallback-ineligible 438, unset 69 | 6 | 11 |
| IntelligentDesign | 123 | 0 | 1 | 263.70 | 30 | 0 | 0 | 0.0000464005 | 1.7596e-7 | 1.7691e-7 | dry-run 13, fallback-ineligible 100, unset 10 | 92 | 10 |
| Lamarck | 237 | 0 | 0 | 211.80 | 16 | 0 | 214 | 0.000160971 | 7.6e-7 | 7.6e-7 | dry-run 34, fallback-ineligible 174, unset 29 | 7 | 0 |
| Ockham | 125 | 0 | 1 | 104.03 | 31 | 0 | 92 | 0.000182611 | 0.00000175533 | 0.00000175966 | dry-run 14, fallback-ineligible 96, unset 15 | 1 | 3 |
| discovery | 132 | 0 | 0 | 144.66 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 105, unset 15 | 132 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 643 | 18 | 4 | 879.25 | 584 | 0 | 20 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 506, unset 70 | 34 | 584 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 134 | 26.75 |
| exchange | 121 | 30.71 |
| fx | 121 | 44.71 |
| industry | 118 | 75.27 |
| location | 140 | 90.77 |
| team | 377 | 444.89 |
| team-ID | 124 | 85.62 |
| team-backprop | 117 | 18.59 |
| team-discovery | 125 | 48.81 |
| team-forests | 132 | 0.53 |
| team-lamarck | 117 | 91.65 |
| team-ockham | 109 | 0.43 |
| team-terminal | 131 | 8.68 |
