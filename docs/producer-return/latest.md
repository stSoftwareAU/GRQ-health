# Producer return (producer-return-v1)

Generated: 2026-12-08T00:44:02.000Z | GRQ version: 1.2.130 | Window: 28 days | Half-life: 7 days

Coverage: 6719 rows, 2026-11-27T16:56:36.000Z → 2026-12-07T23:40:46.000Z, 10.3 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-07T23:40:46.000Z | 3828 | 0.04 | 0.995659 |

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
| Forests | 4 | 40 | 88 |
| Ockham | 1 | 10 | 25 |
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

Follow: not eligible: 10.0 days of ledger coverage (minimum 14); 5 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 10.2 days of ledger coverage (minimum 14); 5 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 10.3 days of ledger coverage (minimum 14); 5 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 692 rows, 2026-11-27T17:45:00.000Z → 2026-12-07T18:49:41.000Z, 10.0 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 56 | 0 | 0 | 32.41 | 0 | 0 | 0 | 0 | dry-run 53, unset 3 | 13 | 0 |
| Forests | 127 | 0 | 1 | 111.09 | 51 | 0.000871049 | 0.00000784123 | 0.00000786482 | dry-run 115, unset 12 | 2 | 2 |
| IntelligentDesign | 40 | 0 | 0 | 95.59 | 22 | 0.000204352 | 0.00000213788 | 0.00000213788 | dry-run 35, unset 5 | 18 | 15 |
| Lamarck | 91 | 0 | 0 | 76.72 | 12 | 0.0000360192 | 4.69475e-7 | 4.69475e-7 | dry-run 80, unset 11 | 2 | 1 |
| Ockham | 46 | 0 | 0 | 38.60 | 3 | 0.0000179837 | 4.65851e-7 | 4.65851e-7 | dry-run 41, unset 5 | 1 | 0 |
| discovery | 47 | 0 | 0 | 52.92 | 0 | 0 | 0 | 0 | dry-run 37, unset 10 | 47 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 55 | 5.49 |
| actualsValidation | 49 | 0.88 |
| fxDaily | 43 | 2.34 |
| quality | 48 | 44.76 |
| snapshot | 44 | 10.86 |
| validation | 46 | 238.11 |

## other

Coverage: 1195 rows, 2026-11-27T16:56:36.000Z → 2026-12-07T23:19:53.000Z, 10.3 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 41 | 0 | 0 | 58.79 | 12 | 0.000013837 | 2.35353e-7 | 2.35353e-7 | unset 41 | 29 | 7 |
| learn | 175 | 0 | 1 | 226.59 | 20 | 0 | 0 | 0 | unset 175 | 9 | 20 |
| sampler | 236 | 80 | 1 | 488.00 | 205 | 0 | 0 | 0 | unset 236 | 22 | 205 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| data | 2 | 191.69 |
| easy | 309 | 463.48 |
| industry | 45 | 28.46 |
| location | 27 | 17.49 |
| scorer | 322 | 237.30 |
| worldUncertaintyIndex | 38 | 0.16 |

## rocket

Coverage: 1839 rows, 2026-11-27T17:02:08.000Z → 2026-12-07T21:06:33.000Z, 10.2 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 447 | 0 | 1 | 664.67 | 17 | 0 | 0 | 0 | dry-run 393, unset 54 | 24 | 17 |
| sampler | 1190 | 81 | 7 | 1493.35 | 1077 | 0 | 0 | 0 | dry-run 1004, fallback-no-table 1, unset 185 | 83 | 1077 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 202 | 237.30 |

## sloth

Coverage: 2993 rows, 2026-11-27T17:03:58.000Z → 2026-12-07T23:40:46.000Z, 10.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 90 | 0 | 0 | 51.02 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 65, unset 10 | 16 | 0 |
| Forests | 431 | 0 | 0 | 387.35 | 198 | 0.00324744 | 0.00000838371 | 0.00000838371 | dry-run 58, fallback-ineligible 304, unset 69 | 6 | 11 |
| IntelligentDesign | 90 | 0 | 1 | 195.92 | 28 | 0.0000459409 | 2.34491e-7 | 2.35892e-7 | dry-run 13, fallback-ineligible 67, unset 10 | 61 | 10 |
| Lamarck | 193 | 0 | 0 | 175.62 | 14 | 0.000152456 | 8.6809e-7 | 8.6809e-7 | dry-run 34, fallback-ineligible 130, unset 29 | 7 | 0 |
| Ockham | 100 | 0 | 1 | 87.19 | 24 | 0.000166893 | 0.00000191421 | 0.00000191772 | dry-run 14, fallback-ineligible 71, unset 15 | 1 | 3 |
| discovery | 103 | 0 | 0 | 113.47 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 76, unset 15 | 103 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 492 | 15 | 4 | 650.03 | 437 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 355, unset 70 | 32 | 437 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 98 | 19.50 |
| exchange | 94 | 23.86 |
| fx | 92 | 33.58 |
| industry | 95 | 60.82 |
| location | 104 | 67.33 |
| team | 284 | 335.17 |
| team-ID | 93 | 63.32 |
| team-backprop | 84 | 13.67 |
| team-discovery | 100 | 37.95 |
| team-forests | 97 | 0.39 |
| team-lamarck | 86 | 66.46 |
| team-ockham | 88 | 0.34 |
| team-terminal | 100 | 6.76 |
