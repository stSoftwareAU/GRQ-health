# Producer return (producer-return-v1)

Generated: 2026-12-09T01:17:31.000Z | GRQ version: 1.2.136 | Window: 28 days | Half-life: 7 days

Coverage: 7357 rows, 2026-11-27T16:56:36.000Z → 2026-12-08T23:51:47.000Z, 11.3 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-08T23:51:47.000Z | 4209 | 0.06 | 0.994122 |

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

Follow: not eligible: 11.2 days of ledger coverage (minimum 14); 6 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 11.3 days of ledger coverage (minimum 14); 6 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 11.3 days of ledger coverage (minimum 14); 6 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 762 rows, 2026-11-27T17:45:00.000Z → 2026-12-08T21:24:23.000Z, 11.2 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 63 | 0 | 0 | 37.22 | 0 | 0 | 0 | 0 | dry-run 60, unset 3 | 18 | 0 |
| Forests | 144 | 0 | 1 | 125.14 | 51 | 0.000871049 | 0.00000696063 | 0.00000698025 | dry-run 132, unset 12 | 2 | 2 |
| IntelligentDesign | 46 | 0 | 0 | 112.42 | 23 | 0.000204352 | 0.00000181774 | 0.00000181774 | dry-run 41, unset 5 | 23 | 16 |
| Lamarck | 99 | 0 | 0 | 83.44 | 12 | 0.0000360192 | 4.31683e-7 | 4.31683e-7 | dry-run 88, unset 11 | 2 | 1 |
| Ockham | 50 | 0 | 0 | 41.95 | 3 | 0.0000179837 | 4.28718e-7 | 4.28718e-7 | dry-run 45, unset 5 | 1 | 0 |
| discovery | 52 | 0 | 0 | 58.33 | 0 | 0 | 0 | 0 | dry-run 42, unset 10 | 52 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 58 | 5.54 |
| actualsValidation | 50 | 1.02 |
| fxDaily | 49 | 2.59 |
| quality | 54 | 45.89 |
| snapshot | 45 | 11.07 |
| validation | 52 | 269.25 |

## other

Coverage: 1287 rows, 2026-11-27T16:56:36.000Z → 2026-12-08T20:39:50.000Z, 11.2 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 43 | 0 | 0 | 63.55 | 13 | 0.000013837 | 2.1773e-7 | 2.1773e-7 | unset 43 | 30 | 8 |
| learn | 196 | 0 | 1 | 250.52 | 20 | 0 | 0 | 0 | unset 196 | 9 | 20 |
| sampler | 247 | 84 | 1 | 525.00 | 215 | 0 | 0 | 0 | unset 247 | 23 | 215 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| data | 2 | 191.69 |
| easy | 333 | 499.49 |
| industry | 46 | 29.09 |
| location | 27 | 17.49 |
| scorer | 353 | 262.09 |
| worldUncertaintyIndex | 40 | 0.16 |

## rocket

Coverage: 2023 rows, 2026-11-27T17:02:08.000Z → 2026-12-08T23:51:47.000Z, 11.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 493 | 0 | 1 | 730.81 | 17 | 0 | 0 | 0 | dry-run 438, fallback-no-table 1, unset 54 | 24 | 17 |
| sampler | 1307 | 102 | 7 | 1662.06 | 1193 | 0 | 0 | 0 | dry-run 1121, fallback-no-table 1, unset 185 | 83 | 1193 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 223 | 261.86 |

## sloth

Coverage: 3285 rows, 2026-11-27T17:03:58.000Z → 2026-12-08T23:25:26.000Z, 11.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 100 | 0 | 0 | 57.55 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 75, unset 10 | 21 | 0 |
| Forests | 478 | 0 | 0 | 425.20 | 198 | 0.00324744 | 0.00000763737 | 0.00000763737 | dry-run 58, fallback-ineligible 351, unset 69 | 6 | 11 |
| IntelligentDesign | 99 | 0 | 1 | 213.50 | 28 | 0.0000459409 | 2.15182e-7 | 2.16453e-7 | dry-run 13, fallback-ineligible 76, unset 10 | 70 | 10 |
| Lamarck | 209 | 0 | 0 | 188.62 | 14 | 0.000152456 | 8.08279e-7 | 8.08279e-7 | dry-run 34, fallback-ineligible 146, unset 29 | 7 | 0 |
| Ockham | 107 | 0 | 1 | 92.87 | 25 | 0.000170338 | 0.00000183406 | 0.0000018379 | dry-run 14, fallback-ineligible 78, unset 15 | 1 | 3 |
| discovery | 107 | 0 | 0 | 117.77 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 80, unset 15 | 107 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 545 | 18 | 4 | 730.88 | 490 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 408, unset 70 | 32 | 490 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 109 | 21.73 |
| exchange | 100 | 25.63 |
| fx | 103 | 38.01 |
| industry | 105 | 67.30 |
| location | 110 | 71.20 |
| team | 313 | 368.98 |
| team-ID | 106 | 72.79 |
| team-backprop | 98 | 16.03 |
| team-discovery | 109 | 41.52 |
| team-forests | 109 | 0.43 |
| team-lamarck | 95 | 73.68 |
| team-ockham | 95 | 0.37 |
| team-terminal | 109 | 7.49 |
