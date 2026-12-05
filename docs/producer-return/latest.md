# Producer return (producer-return-v1)

Generated: 2026-12-05T03:27:09.000Z | GRQ version: 1.2.124 | Window: 28 days | Half-life: 7 days

Coverage: 4827 rows, 2026-11-27T16:56:36.000Z → 2026-12-05T03:04:09.000Z, 7.4 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-05T02:14:29.000Z | 2744 | 0.05 | 0.995016 |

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
| Forests | 3 | 30 | 59 |
| Ockham | 1 | 10 | 10 |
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
| Forests | 4 | 40 | 87 |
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

Follow: not eligible: 7.4 days of ledger coverage (minimum 14); 2 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 7.3 days of ledger coverage (minimum 14); 2 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 7.4 days of ledger coverage (minimum 14); 2 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 488 rows, 2026-11-27T17:45:00.000Z → 2026-12-05T03:04:09.000Z, 7.4 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 39 | 0 | 0 | 23.41 | 0 | 0 | 0 | 0 | dry-run 36, unset 3 | 11 | 0 |
| Forests | 94 | 0 | 1 | 82.49 | 40 | 0.00075683 | 0.0000091753 | 0.00000920525 | dry-run 82, unset 12 | 2 | 2 |
| IntelligentDesign | 25 | 0 | 0 | 58.38 | 14 | 0.0000160237 | 2.74484e-7 | 2.74484e-7 | dry-run 20, unset 5 | 11 | 10 |
| Lamarck | 72 | 0 | 0 | 60.70 | 10 | 0.0000226018 | 3.72341e-7 | 3.72341e-7 | dry-run 61, unset 11 | 2 | 1 |
| Ockham | 25 | 0 | 0 | 21.15 | 3 | 0.0000179837 | 8.50381e-7 | 8.50381e-7 | dry-run 20, unset 5 | 1 | 0 |
| discovery | 36 | 0 | 0 | 40.62 | 0 | 0 | 0 | 0 | dry-run 26, unset 10 | 36 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 39 | 4.44 |
| actualsValidation | 33 | 0.65 |
| fxDaily | 27 | 1.54 |
| quality | 38 | 37.32 |
| snapshot | 27 | 6.44 |
| validation | 33 | 169.33 |

## other

Coverage: 873 rows, 2026-11-27T16:56:36.000Z → 2026-12-05T01:45:06.000Z, 7.4 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 33 | 0 | 0 | 48.86 | 12 | 0.000013837 | 2.83205e-7 | 2.83205e-7 | unset 33 | 21 | 7 |
| learn | 122 | 0 | 1 | 163.07 | 16 | 0 | 0 | 0 | unset 122 | 9 | 16 |
| sampler | 185 | 43 | 0 | 372.30 | 159 | 0 | 0 | 0 | unset 185 | 20 | 159 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 219 | 328.60 |
| industry | 33 | 20.67 |
| location | 22 | 14.23 |
| scorer | 228 | 171.63 |
| worldUncertaintyIndex | 31 | 0.11 |

## rocket

Coverage: 1325 rows, 2026-11-27T17:02:08.000Z → 2026-12-05T01:13:55.000Z, 7.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 310 | 0 | 1 | 462.34 | 15 | 0 | 0 | 0 | dry-run 256, unset 54 | 24 | 15 |
| sampler | 869 | 23 | 6 | 1083.44 | 761 | 0 | 0 | 0 | dry-run 683, fallback-no-table 1, unset 185 | 83 | 761 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 146 | 171.20 |

## sloth

Coverage: 2141 rows, 2026-11-27T17:03:58.000Z → 2026-12-05T02:25:19.000Z, 7.4 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 62 | 0 | 0 | 37.03 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 37, unset 10 | 15 | 0 |
| Forests | 303 | 0 | 0 | 279.92 | 185 | 0.0031248 | 0.0000111633 | 0.0000111633 | dry-run 58, fallback-ineligible 176, unset 69 | 6 | 11 |
| IntelligentDesign | 66 | 0 | 1 | 146.17 | 27 | 0.0000459409 | 3.14294e-7 | 3.1613e-7 | dry-run 13, fallback-ineligible 43, unset 10 | 38 | 9 |
| Lamarck | 141 | 0 | 0 | 131.52 | 13 | 0.000150141 | 0.00000114156 | 0.00000114156 | dry-run 34, fallback-ineligible 78, unset 29 | 7 | 0 |
| Ockham | 64 | 0 | 1 | 56.92 | 23 | 0.000163447 | 0.00000287129 | 0.00000287326 | dry-run 14, fallback-ineligible 35, unset 15 | 1 | 3 |
| discovery | 79 | 0 | 0 | 86.84 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 52, unset 15 | 79 | 0 |
| discoveryReplay | 69 | 0 | 0 | 6.93 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 45, unset 10 | 69 | 0 |
| sampler | 348 | 1 | 3 | 452.06 | 296 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 211, unset 70 | 32 | 296 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 65 | 12.89 |
| exchange | 72 | 18.70 |
| fx | 66 | 24.07 |
| industry | 63 | 40.64 |
| location | 73 | 47.26 |
| team | 209 | 246.38 |
| team-ID | 63 | 41.29 |
| team-backprop | 62 | 10.13 |
| team-discovery | 78 | 29.92 |
| team-forests | 65 | 0.25 |
| team-lamarck | 65 | 50.29 |
| team-ockham | 58 | 0.22 |
| team-terminal | 70 | 4.72 |
