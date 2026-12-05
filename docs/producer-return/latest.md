# Producer return (producer-return-v1)

Generated: 2026-12-05T16:26:25.000Z | GRQ version: 1.2.124 | Window: 28 days | Half-life: 7 days

Coverage: 5179 rows, 2026-11-27T16:56:36.000Z → 2026-12-05T15:20:13.000Z, 7.9 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-05T15:20:13.000Z | 2953 | 0.05 | 0.995458 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 6 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 59 |
| Ockham | 1 | 10 | 9 |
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
| Lamarck | 2 | 20 | 14 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 88 |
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

Follow: not eligible: 7.7 days of ledger coverage (minimum 14); 2 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 7.9 days of ledger coverage (minimum 14); 2 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 7.9 days of ledger coverage (minimum 14); 2 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 532 rows, 2026-11-27T17:45:00.000Z → 2026-12-05T11:25:26.000Z, 7.7 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 43 | 0 | 0 | 25.51 | 0 | 0 | 0 | 0 | dry-run 40, unset 3 | 12 | 0 |
| Forests | 100 | 0 | 1 | 88.57 | 42 | 0.000768658 | 0.00000867824 | 0.00000870596 | dry-run 88, unset 12 | 2 | 2 |
| IntelligentDesign | 28 | 0 | 0 | 67.33 | 16 | 0.0000160237 | 2.37973e-7 | 2.37973e-7 | dry-run 23, unset 5 | 12 | 12 |
| Lamarck | 76 | 0 | 0 | 64.01 | 11 | 0.0000236784 | 3.6991e-7 | 3.6991e-7 | dry-run 65, unset 11 | 2 | 1 |
| Ockham | 28 | 0 | 0 | 23.63 | 3 | 0.0000179837 | 7.60963e-7 | 7.60963e-7 | dry-run 23, unset 5 | 1 | 0 |
| discovery | 40 | 0 | 0 | 45.16 | 0 | 0 | 0 | 0 | dry-run 30, unset 10 | 40 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 42 | 4.92 |
| actualsValidation | 37 | 0.70 |
| fxDaily | 30 | 1.58 |
| quality | 40 | 37.35 |
| snapshot | 32 | 7.38 |
| validation | 36 | 184.84 |

## other

Coverage: 928 rows, 2026-11-27T16:56:36.000Z → 2026-12-05T13:09:56.000Z, 7.8 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 35 | 0 | 0 | 50.96 | 12 | 0.000013837 | 2.71506e-7 | 2.71506e-7 | unset 35 | 23 | 7 |
| learn | 128 | 0 | 1 | 170.52 | 16 | 0 | 0 | 0 | unset 128 | 9 | 16 |
| sampler | 197 | 55 | 0 | 383.15 | 171 | 0 | 0 | 0 | unset 197 | 20 | 171 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 237 | 355.61 |
| industry | 34 | 21.25 |
| location | 24 | 15.51 |
| scorer | 241 | 179.84 |
| worldUncertaintyIndex | 32 | 0.13 |

## rocket

Coverage: 1445 rows, 2026-11-27T17:02:08.000Z → 2026-12-05T15:20:13.000Z, 7.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 339 | 0 | 1 | 504.07 | 15 | 0 | 0 | 0 | dry-run 285, unset 54 | 24 | 15 |
| sampler | 946 | 41 | 6 | 1170.04 | 837 | 0 | 0 | 0 | dry-run 760, fallback-no-table 1, unset 185 | 83 | 837 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 160 | 187.79 |

## sloth

Coverage: 2274 rows, 2026-11-27T17:03:58.000Z → 2026-12-05T14:06:55.000Z, 7.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 66 | 0 | 0 | 38.84 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 41, unset 10 | 15 | 0 |
| Forests | 321 | 0 | 0 | 296.10 | 187 | 0.00313635 | 0.0000105923 | 0.0000105923 | dry-run 58, fallback-ineligible 194, unset 69 | 6 | 11 |
| IntelligentDesign | 70 | 0 | 1 | 156.49 | 27 | 0.0000459409 | 2.93579e-7 | 2.95306e-7 | dry-run 13, fallback-ineligible 47, unset 10 | 42 | 9 |
| Lamarck | 149 | 0 | 0 | 138.44 | 13 | 0.000150141 | 0.00000108448 | 0.00000108448 | dry-run 34, fallback-ineligible 86, unset 29 | 7 | 0 |
| Ockham | 71 | 0 | 1 | 62.87 | 23 | 0.000163447 | 0.00000259962 | 0.00000260229 | dry-run 14, fallback-ineligible 42, unset 15 | 1 | 3 |
| discovery | 82 | 0 | 0 | 90.17 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 55, unset 15 | 82 | 0 |
| discoveryReplay | 73 | 0 | 0 | 7.39 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 49, unset 10 | 73 | 0 |
| sampler | 370 | 3 | 3 | 479.55 | 318 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 233, unset 70 | 32 | 318 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 69 | 13.76 |
| exchange | 73 | 18.90 |
| fx | 70 | 25.67 |
| industry | 68 | 43.69 |
| location | 77 | 49.87 |
| team | 224 | 264.17 |
| team-ID | 66 | 43.51 |
| team-backprop | 66 | 10.76 |
| team-discovery | 78 | 29.92 |
| team-forests | 71 | 0.28 |
| team-lamarck | 69 | 53.54 |
| team-ockham | 63 | 0.24 |
| team-terminal | 78 | 5.20 |
