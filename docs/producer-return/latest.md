# Producer return (producer-return-v1)

Generated: 2026-12-08T13:05:39.000Z | GRQ version: 1.2.133 | Window: 28 days | Half-life: 7 days

Coverage: 7035 rows, 2026-11-27T16:56:36.000Z → 2026-12-08T11:46:37.000Z, 10.8 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-08T11:43:55.000Z | 4021 | 0.06 | 0.994395 |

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

Follow: not eligible: 10.4 days of ledger coverage (minimum 14); 5 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 10.8 days of ledger coverage (minimum 14); 5 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 10.7 days of ledger coverage (minimum 14); 5 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 720 rows, 2026-11-27T17:45:00.000Z → 2026-12-08T03:14:17.000Z, 10.4 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 58 | 0 | 0 | 33.71 | 0 | 0 | 0 | 0 | dry-run 55, unset 3 | 14 | 0 |
| Forests | 134 | 0 | 1 | 116.70 | 51 | 0.000871049 | 0.00000746377 | 0.00000748576 | dry-run 122, unset 12 | 2 | 2 |
| IntelligentDesign | 43 | 0 | 0 | 103.78 | 22 | 0.000204352 | 0.00000196909 | 0.00000196909 | dry-run 38, unset 5 | 21 | 15 |
| Lamarck | 95 | 0 | 0 | 80.13 | 12 | 0.0000360192 | 4.4953e-7 | 4.4953e-7 | dry-run 84, unset 11 | 2 | 1 |
| Ockham | 46 | 0 | 0 | 38.60 | 3 | 0.0000179837 | 4.65851e-7 | 4.65851e-7 | dry-run 41, unset 5 | 1 | 0 |
| discovery | 49 | 0 | 0 | 55.03 | 0 | 0 | 0 | 0 | dry-run 39, unset 10 | 49 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 58 | 5.54 |
| actualsValidation | 49 | 0.88 |
| fxDaily | 46 | 2.38 |
| quality | 50 | 44.78 |
| snapshot | 44 | 10.86 |
| validation | 48 | 249.02 |

## other

Coverage: 1252 rows, 2026-11-27T16:56:36.000Z → 2026-12-08T11:46:37.000Z, 10.8 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 41 | 0 | 0 | 58.79 | 12 | 0.000013837 | 2.35353e-7 | 2.35353e-7 | unset 41 | 29 | 7 |
| learn | 189 | 0 | 1 | 242.36 | 20 | 0 | 0 | 0 | unset 189 | 9 | 20 |
| sampler | 243 | 84 | 1 | 507.83 | 211 | 0 | 0 | 0 | unset 243 | 23 | 211 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| data | 2 | 191.69 |
| easy | 321 | 481.48 |
| industry | 46 | 29.09 |
| location | 27 | 17.49 |
| scorer | 343 | 253.22 |
| worldUncertaintyIndex | 40 | 0.16 |

## rocket

Coverage: 1945 rows, 2026-11-27T17:02:08.000Z → 2026-12-08T11:43:55.000Z, 10.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 473 | 0 | 1 | 702.28 | 17 | 0 | 0 | 0 | dry-run 418, fallback-no-table 1, unset 54 | 24 | 17 |
| sampler | 1256 | 100 | 7 | 1585.60 | 1143 | 0 | 0 | 0 | dry-run 1070, fallback-no-table 1, unset 185 | 83 | 1143 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 216 | 253.68 |

## sloth

Coverage: 3118 rows, 2026-11-27T17:03:58.000Z → 2026-12-08T09:46:52.000Z, 10.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 95 | 0 | 0 | 54.90 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 70, unset 10 | 19 | 0 |
| Forests | 450 | 0 | 0 | 402.41 | 198 | 0.00324744 | 0.00000807004 | 0.00000807004 | dry-run 58, fallback-ineligible 323, unset 69 | 6 | 11 |
| IntelligentDesign | 95 | 0 | 1 | 205.55 | 28 | 0.0000459409 | 2.235e-7 | 2.24823e-7 | dry-run 13, fallback-ineligible 72, unset 10 | 66 | 10 |
| Lamarck | 200 | 0 | 0 | 181.23 | 14 | 0.000152456 | 8.41225e-7 | 8.41225e-7 | dry-run 34, fallback-ineligible 137, unset 29 | 7 | 0 |
| Ockham | 105 | 0 | 1 | 91.27 | 25 | 0.000170338 | 0.00000186629 | 0.00000186992 | dry-run 14, fallback-ineligible 76, unset 15 | 1 | 3 |
| discovery | 105 | 0 | 0 | 115.65 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 78, unset 15 | 105 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 515 | 18 | 4 | 683.99 | 460 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 378, unset 70 | 32 | 460 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 101 | 20.10 |
| exchange | 95 | 24.23 |
| fx | 96 | 35.18 |
| industry | 100 | 64.06 |
| location | 107 | 69.29 |
| team | 302 | 356.20 |
| team-ID | 96 | 65.56 |
| team-backprop | 88 | 14.43 |
| team-discovery | 102 | 38.84 |
| team-forests | 101 | 0.41 |
| team-lamarck | 90 | 69.70 |
| team-ockham | 93 | 0.36 |
| team-terminal | 103 | 6.94 |
