# Producer return (producer-return-v1)

Generated: 2026-12-06T11:43:07.000Z | GRQ version: 1.2.128 | Window: 28 days | Half-life: 7 days

Coverage: 5743 rows, 2026-11-27T16:56:36.000Z → 2026-12-06T10:10:35.000Z, 8.7 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-06T10:10:35.000Z | 3280 | 0.06 | 0.993657 |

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
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 60 |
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

Follow: not eligible: 8.6 days of ledger coverage (minimum 14); 3 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 8.7 days of ledger coverage (minimum 14); 3 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 8.7 days of ledger coverage (minimum 14); 3 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 582 rows, 2026-11-27T17:45:00.000Z → 2026-12-06T07:30:53.000Z, 8.6 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 45 | 0 | 0 | 27.00 | 0 | 0 | 0 | 0 | dry-run 42, unset 3 | 13 | 0 |
| Forests | 108 | 0 | 1 | 95.40 | 44 | 0.00079264 | 0.00000830819 | 0.00000833444 | dry-run 96, unset 12 | 2 | 2 |
| IntelligentDesign | 30 | 0 | 0 | 73.07 | 16 | 0.0000160237 | 2.1929e-7 | 2.1929e-7 | dry-run 25, unset 5 | 14 | 12 |
| Lamarck | 83 | 0 | 0 | 69.94 | 11 | 0.0000236784 | 3.38534e-7 | 3.38534e-7 | dry-run 72, unset 11 | 2 | 1 |
| Ockham | 35 | 0 | 0 | 29.56 | 3 | 0.0000179837 | 6.0847e-7 | 6.0847e-7 | dry-run 30, unset 5 | 1 | 0 |
| discovery | 42 | 0 | 0 | 47.47 | 0 | 0 | 0 | 0 | dry-run 32, unset 10 | 42 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 46 | 5.02 |
| actualsValidation | 39 | 0.74 |
| fxDaily | 35 | 1.87 |
| quality | 42 | 38.40 |
| snapshot | 37 | 9.35 |
| validation | 40 | 207.09 |

## other

Coverage: 1032 rows, 2026-11-27T16:56:36.000Z → 2026-12-06T09:54:42.000Z, 8.7 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 38 | 0 | 0 | 54.22 | 12 | 0.000013837 | 2.5519e-7 | 2.5519e-7 | unset 38 | 26 | 7 |
| learn | 148 | 0 | 1 | 194.90 | 17 | 0 | 0 | 0 | unset 148 | 9 | 17 |
| sampler | 208 | 62 | 0 | 424.70 | 180 | 0 | 0 | 0 | unset 208 | 21 | 180 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| data | 2 | 191.69 |
| easy | 261 | 391.46 |
| industry | 38 | 24.01 |
| location | 26 | 16.82 |
| scorer | 275 | 204.57 |
| worldUncertaintyIndex | 36 | 0.14 |

## rocket

Coverage: 1594 rows, 2026-11-27T17:02:08.000Z → 2026-12-06T10:10:35.000Z, 8.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 379 | 0 | 1 | 565.32 | 15 | 0 | 0 | 0 | dry-run 325, unset 54 | 24 | 15 |
| sampler | 1041 | 58 | 7 | 1282.55 | 930 | 0 | 0 | 0 | dry-run 855, fallback-no-table 1, unset 185 | 83 | 930 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 174 | 204.17 |

## sloth

Coverage: 2535 rows, 2026-11-27T17:03:58.000Z → 2026-12-06T10:00:22.000Z, 8.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 78 | 0 | 0 | 44.63 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 53, unset 10 | 15 | 0 |
| Forests | 366 | 0 | 0 | 333.91 | 194 | 0.00322456 | 0.00000965708 | 0.00000965708 | dry-run 58, fallback-ineligible 239, unset 69 | 6 | 11 |
| IntelligentDesign | 78 | 0 | 1 | 174.07 | 27 | 0.0000459409 | 2.63921e-7 | 2.65453e-7 | dry-run 13, fallback-ineligible 55, unset 10 | 50 | 9 |
| Lamarck | 167 | 0 | 0 | 153.95 | 14 | 0.000152456 | 9.90329e-7 | 9.90329e-7 | dry-run 34, fallback-ineligible 104, unset 29 | 7 | 0 |
| Ockham | 84 | 0 | 1 | 73.84 | 23 | 0.000163447 | 0.00000221362 | 0.00000221658 | dry-run 14, fallback-ineligible 55, unset 15 | 1 | 3 |
| discovery | 89 | 0 | 0 | 97.95 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 62, unset 15 | 89 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 408 | 7 | 4 | 525.46 | 355 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 271, unset 70 | 32 | 355 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 78 | 15.59 |
| exchange | 82 | 21.11 |
| fx | 78 | 28.53 |
| industry | 76 | 48.86 |
| location | 87 | 56.26 |
| team | 239 | 281.65 |
| team-ID | 75 | 50.16 |
| team-backprop | 72 | 11.73 |
| team-discovery | 89 | 33.42 |
| team-forests | 79 | 0.32 |
| team-lamarck | 76 | 58.43 |
| team-ockham | 72 | 0.28 |
| team-terminal | 83 | 5.64 |
