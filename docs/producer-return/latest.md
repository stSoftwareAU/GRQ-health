# Producer return (producer-return-v1)

Generated: 2026-12-08T19:06:54.000Z | GRQ version: 1.2.135 | Window: 28 days | Half-life: 7 days

Coverage: 7196 rows, 2026-11-27T16:56:36.000Z → 2026-12-08T17:34:02.000Z, 11.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-08T17:34:02.000Z | 4100 | 0.06 | 0.993634 |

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

Follow: not eligible: 10.9 days of ledger coverage (minimum 14); 5 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 11.0 days of ledger coverage (minimum 14); 5 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 11.0 days of ledger coverage (minimum 14); 5 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 742 rows, 2026-11-27T17:45:00.000Z → 2026-12-08T14:51:38.000Z, 10.9 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 62 | 0 | 0 | 36.41 | 0 | 0 | 0 | 0 | dry-run 59, unset 3 | 17 | 0 |
| Forests | 139 | 0 | 1 | 120.90 | 51 | 0.000871049 | 0.00000720477 | 0.00000722552 | dry-run 127, unset 12 | 2 | 2 |
| IntelligentDesign | 45 | 0 | 0 | 109.43 | 23 | 0.000204352 | 0.00000186746 | 0.00000186746 | dry-run 40, unset 5 | 22 | 16 |
| Lamarck | 96 | 0 | 0 | 80.94 | 12 | 0.0000360192 | 4.45031e-7 | 4.45031e-7 | dry-run 85, unset 11 | 2 | 1 |
| Ockham | 49 | 0 | 0 | 41.13 | 3 | 0.0000179837 | 4.37198e-7 | 4.37198e-7 | dry-run 44, unset 5 | 1 | 0 |
| discovery | 50 | 0 | 0 | 56.07 | 0 | 0 | 0 | 0 | dry-run 40, unset 10 | 50 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 58 | 5.54 |
| actualsValidation | 49 | 0.88 |
| fxDaily | 48 | 2.40 |
| quality | 52 | 45.87 |
| snapshot | 44 | 10.86 |
| validation | 50 | 257.89 |

## other

Coverage: 1268 rows, 2026-11-27T16:56:36.000Z → 2026-12-08T15:58:42.000Z, 11.0 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 43 | 0 | 0 | 63.55 | 13 | 0.000013837 | 2.1773e-7 | 2.1773e-7 | unset 43 | 30 | 8 |
| learn | 189 | 0 | 1 | 242.36 | 20 | 0 | 0 | 0 | unset 189 | 9 | 20 |
| sampler | 245 | 84 | 1 | 511.38 | 213 | 0 | 0 | 0 | unset 245 | 23 | 213 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| data | 2 | 191.69 |
| easy | 333 | 499.49 |
| industry | 46 | 29.09 |
| location | 27 | 17.49 |
| scorer | 343 | 253.22 |
| worldUncertaintyIndex | 40 | 0.16 |

## rocket

Coverage: 1976 rows, 2026-11-27T17:02:08.000Z → 2026-12-08T17:34:02.000Z, 11.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 477 | 0 | 1 | 708.10 | 17 | 0 | 0 | 0 | dry-run 422, fallback-no-table 1, unset 54 | 24 | 17 |
| sampler | 1276 | 100 | 7 | 1615.46 | 1162 | 0 | 0 | 0 | dry-run 1090, fallback-no-table 1, unset 185 | 83 | 1162 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 223 | 261.86 |

## sloth

Coverage: 3210 rows, 2026-11-27T17:03:58.000Z → 2026-12-08T16:53:24.000Z, 11.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 98 | 0 | 0 | 56.39 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 73, unset 10 | 20 | 0 |
| Forests | 459 | 0 | 0 | 409.65 | 198 | 0.00324744 | 0.00000792729 | 0.00000792729 | dry-run 58, fallback-ineligible 332, unset 69 | 6 | 11 |
| IntelligentDesign | 95 | 0 | 1 | 205.55 | 28 | 0.0000459409 | 2.235e-7 | 2.24846e-7 | dry-run 13, fallback-ineligible 72, unset 10 | 66 | 10 |
| Lamarck | 207 | 0 | 0 | 186.87 | 14 | 0.000152456 | 8.15842e-7 | 8.15842e-7 | dry-run 34, fallback-ineligible 144, unset 29 | 7 | 0 |
| Ockham | 106 | 0 | 1 | 92.07 | 25 | 0.000170338 | 0.00000185001 | 0.00000185373 | dry-run 14, fallback-ineligible 77, unset 15 | 1 | 3 |
| discovery | 107 | 0 | 0 | 117.77 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 80, unset 15 | 107 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 531 | 18 | 4 | 709.13 | 476 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 394, unset 70 | 32 | 476 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 107 | 21.34 |
| exchange | 97 | 24.60 |
| fx | 103 | 38.01 |
| industry | 103 | 66.02 |
| location | 108 | 69.92 |
| team | 311 | 366.71 |
| team-ID | 101 | 69.07 |
| team-backprop | 91 | 14.92 |
| team-discovery | 108 | 41.05 |
| team-forests | 107 | 0.43 |
| team-lamarck | 93 | 72.09 |
| team-ockham | 94 | 0.37 |
| team-terminal | 105 | 7.09 |
