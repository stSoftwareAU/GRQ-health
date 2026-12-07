# Producer return (producer-return-v1)

Generated: 2026-12-07T18:41:31.000Z | GRQ version: 1.2.130 | Window: 28 days | Half-life: 7 days

Coverage: 6555 rows, 2026-11-27T16:56:36.000Z → 2026-12-07T17:35:58.000Z, 10.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-07T17:35:58.000Z | 3731 | 0.05 | 0.995503 |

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

Follow: not eligible: 10.0 days of ledger coverage (minimum 14); 4 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 10.0 days of ledger coverage (minimum 14); 4 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 669 rows, 2026-11-27T17:45:00.000Z → 2026-12-07T10:34:54.000Z, 9.7 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 53 | 0 | 0 | 31.44 | 0 | 0 | 0 | 0 | dry-run 50, unset 3 | 13 | 0 |
| Forests | 123 | 0 | 1 | 107.86 | 51 | 0.000871049 | 0.00000807564 | 0.00000810029 | dry-run 111, unset 12 | 2 | 2 |
| IntelligentDesign | 38 | 0 | 0 | 91.30 | 22 | 0.000204352 | 0.0000022383 | 0.0000022383 | dry-run 33, unset 5 | 16 | 15 |
| Lamarck | 88 | 0 | 0 | 74.23 | 12 | 0.0000360192 | 4.85225e-7 | 4.85225e-7 | dry-run 77, unset 11 | 2 | 1 |
| Ockham | 43 | 0 | 0 | 36.08 | 3 | 0.0000179837 | 4.98419e-7 | 4.98419e-7 | dry-run 38, unset 5 | 1 | 0 |
| discovery | 45 | 0 | 0 | 50.74 | 0 | 0 | 0 | 0 | dry-run 35, unset 10 | 45 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 54 | 5.47 |
| actualsValidation | 48 | 0.87 |
| fxDaily | 42 | 2.16 |
| quality | 48 | 44.76 |
| snapshot | 41 | 10.09 |
| validation | 46 | 238.11 |

## other

Coverage: 1157 rows, 2026-11-27T16:56:36.000Z → 2026-12-07T15:17:57.000Z, 9.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 40 | 0 | 0 | 56.43 | 12 | 0.000013837 | 2.45204e-7 | 2.45204e-7 | unset 40 | 28 | 7 |
| learn | 168 | 0 | 1 | 218.90 | 20 | 0 | 0 | 0 | unset 168 | 9 | 20 |
| sampler | 231 | 78 | 1 | 474.38 | 200 | 0 | 0 | 0 | unset 231 | 22 | 200 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| data | 2 | 191.69 |
| easy | 297 | 445.47 |
| industry | 44 | 27.81 |
| location | 27 | 17.49 |
| scorer | 310 | 228.74 |
| worldUncertaintyIndex | 38 | 0.16 |

## rocket

Coverage: 1809 rows, 2026-11-27T17:02:08.000Z → 2026-12-07T17:35:58.000Z, 10.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 442 | 0 | 1 | 657.46 | 17 | 0 | 0 | 0 | dry-run 388, unset 54 | 24 | 17 |
| sampler | 1165 | 77 | 7 | 1457.45 | 1053 | 0 | 0 | 0 | dry-run 979, fallback-no-table 1, unset 185 | 83 | 1053 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 202 | 237.30 |

## sloth

Coverage: 2920 rows, 2026-11-27T17:03:58.000Z → 2026-12-07T16:17:40.000Z, 10.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 88 | 0 | 0 | 49.63 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 63, unset 10 | 15 | 0 |
| Forests | 417 | 0 | 0 | 376.05 | 198 | 0.00324744 | 0.0000086357 | 0.0000086357 | dry-run 58, fallback-ineligible 290, unset 69 | 6 | 11 |
| IntelligentDesign | 88 | 0 | 1 | 191.33 | 28 | 0.0000459409 | 2.40113e-7 | 2.41552e-7 | dry-run 13, fallback-ineligible 65, unset 10 | 59 | 10 |
| Lamarck | 185 | 0 | 0 | 169.04 | 14 | 0.000152456 | 9.01882e-7 | 9.01882e-7 | dry-run 34, fallback-ineligible 122, unset 29 | 7 | 0 |
| Ockham | 98 | 0 | 1 | 85.52 | 23 | 0.000163447 | 0.00000191113 | 0.00000191449 | dry-run 14, fallback-ineligible 69, unset 15 | 1 | 3 |
| discovery | 99 | 0 | 0 | 108.90 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 72, unset 15 | 99 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 481 | 15 | 4 | 633.01 | 426 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 344, unset 70 | 32 | 426 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 96 | 19.15 |
| exchange | 94 | 23.86 |
| fx | 91 | 33.24 |
| industry | 89 | 57.14 |
| location | 100 | 64.72 |
| team | 283 | 334.03 |
| team-ID | 92 | 62.54 |
| team-backprop | 81 | 13.00 |
| team-discovery | 98 | 37.07 |
| team-forests | 94 | 0.38 |
| team-lamarck | 85 | 65.64 |
| team-ockham | 84 | 0.33 |
| team-terminal | 98 | 6.65 |
