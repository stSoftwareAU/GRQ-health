# Producer return (producer-return-v1)

Generated: 2026-12-07T12:35:22.000Z | GRQ version: 1.2.130 | Window: 28 days | Half-life: 7 days

Coverage: 6424 rows, 2026-11-27T16:56:36.000Z → 2026-12-07T11:39:43.000Z, 9.8 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-07T11:00:18.000Z | 3651 | 0.07 | 0.993484 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 5 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 17 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 49 |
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

Follow: not eligible: 9.7 days of ledger coverage (minimum 14); 4 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 9.7 days of ledger coverage (minimum 14); 4 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 9.8 days of ledger coverage (minimum 14); 4 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 659 rows, 2026-11-27T17:45:00.000Z → 2026-12-07T10:34:54.000Z, 9.7 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 52 | 0 | 0 | 30.66 | 0 | 0 | 0 | 0 | dry-run 49, unset 3 | 13 | 0 |
| Forests | 122 | 0 | 1 | 107.02 | 51 | 0.000871049 | 0.00000813949 | 0.00000816411 | dry-run 110, unset 12 | 2 | 2 |
| IntelligentDesign | 37 | 0 | 0 | 88.40 | 21 | 0.000204352 | 0.00000231172 | 0.00000231172 | dry-run 32, unset 5 | 16 | 14 |
| Lamarck | 88 | 0 | 0 | 74.23 | 12 | 0.0000360192 | 4.85225e-7 | 4.85225e-7 | dry-run 77, unset 11 | 2 | 1 |
| Ockham | 41 | 0 | 0 | 34.46 | 3 | 0.0000179837 | 5.21849e-7 | 5.21849e-7 | dry-run 36, unset 5 | 1 | 0 |
| discovery | 45 | 0 | 0 | 50.74 | 0 | 0 | 0 | 0 | dry-run 35, unset 10 | 45 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 54 | 5.47 |
| actualsValidation | 47 | 0.86 |
| fxDaily | 40 | 2.14 |
| quality | 48 | 44.76 |
| snapshot | 41 | 10.09 |
| validation | 44 | 225.63 |

## other

Coverage: 1147 rows, 2026-11-27T16:56:36.000Z → 2026-12-07T11:05:28.000Z, 9.8 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 40 | 0 | 0 | 56.43 | 12 | 0.000013837 | 2.45204e-7 | 2.45204e-7 | unset 40 | 28 | 7 |
| learn | 168 | 0 | 1 | 218.90 | 20 | 0 | 0 | 0 | unset 168 | 9 | 20 |
| sampler | 225 | 75 | 1 | 453.39 | 195 | 0 | 0 | 0 | unset 225 | 21 | 195 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| data | 2 | 191.69 |
| easy | 297 | 445.47 |
| industry | 41 | 25.93 |
| location | 27 | 17.49 |
| scorer | 310 | 228.74 |
| worldUncertaintyIndex | 37 | 0.15 |

## rocket

Coverage: 1766 rows, 2026-11-27T17:02:08.000Z → 2026-12-07T10:49:45.000Z, 9.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 428 | 0 | 1 | 637.23 | 17 | 0 | 0 | 0 | dry-run 374, unset 54 | 24 | 17 |
| sampler | 1143 | 75 | 7 | 1425.55 | 1032 | 0 | 0 | 0 | dry-run 957, fallback-no-table 1, unset 185 | 83 | 1032 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 195 | 228.62 |

## sloth

Coverage: 2852 rows, 2026-11-27T17:03:58.000Z → 2026-12-07T11:39:43.000Z, 9.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 87 | 0 | 0 | 48.97 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 62, unset 10 | 15 | 0 |
| Forests | 403 | 0 | 0 | 364.65 | 198 | 0.00324744 | 0.00000890561 | 0.00000890561 | dry-run 58, fallback-ineligible 276, unset 69 | 6 | 11 |
| IntelligentDesign | 86 | 0 | 1 | 186.51 | 27 | 0.0000459409 | 2.46321e-7 | 2.47799e-7 | dry-run 13, fallback-ineligible 63, unset 10 | 58 | 9 |
| Lamarck | 181 | 0 | 0 | 165.50 | 14 | 0.000152456 | 9.21182e-7 | 9.21182e-7 | dry-run 34, fallback-ineligible 118, unset 29 | 7 | 0 |
| Ockham | 98 | 0 | 1 | 85.52 | 23 | 0.000163447 | 0.00000191113 | 0.00000191426 | dry-run 14, fallback-ineligible 69, unset 15 | 1 | 3 |
| discovery | 98 | 0 | 0 | 107.71 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 71, unset 15 | 98 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 469 | 14 | 4 | 615.24 | 414 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 332, unset 70 | 32 | 414 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 93 | 18.53 |
| exchange | 91 | 23.11 |
| fx | 90 | 32.67 |
| industry | 89 | 57.14 |
| location | 100 | 64.72 |
| team | 273 | 321.83 |
| team-ID | 89 | 60.41 |
| team-backprop | 78 | 12.55 |
| team-discovery | 97 | 36.66 |
| team-forests | 91 | 0.37 |
| team-lamarck | 83 | 64.02 |
| team-ockham | 82 | 0.32 |
| team-terminal | 95 | 6.37 |
