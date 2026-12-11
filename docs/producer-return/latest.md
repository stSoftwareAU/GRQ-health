# Producer return (producer-return-v1)

Generated: 2026-12-11T10:01:22.000Z | GRQ version: 1.2.145 | Window: 28 days | Half-life: 7 days

Coverage: 8799 rows, 2026-11-27T16:56:36.000Z → 2026-12-11T08:38:46.000Z, 13.7 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-11T08:38:46.000Z | 5035 | 0.06 | 0.994336 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 16 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 50 |
| Ockham | 1 | 10 | 8 |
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
| Forests | 4 | 40 | 85 |
| Ockham | 1 | 10 | 28 |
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

Follow: not eligible: 13.4 days of ledger coverage (minimum 14)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 13.6 days of ledger coverage (minimum 14)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 13.6 days of ledger coverage (minimum 14)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 899 rows, 2026-11-27T17:45:00.000Z → 2026-12-11T04:04:37.000Z, 13.4 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 71 | 0 | 0 | 42.78 | 0 | 0 | 48 | 0 | 0 | 0 | dry-run 68, unset 3 | 23 | 0 |
| Forests | 172 | 1 | 1 | 147.45 | 51 | 0 | 117 | 0.000871049 | 0.00000590732 | 0.00000592294 | dry-run 160, unset 12 | 2 | 2 |
| IntelligentDesign | 55 | 0 | 0 | 132.62 | 27 | 0 | 0 | 0.000204352 | 0.00000154094 | 0.00000154094 | dry-run 50, unset 5 | 28 | 20 |
| Lamarck | 109 | 0 | 0 | 91.98 | 12 | 0 | 95 | 0.0000360192 | 3.91589e-7 | 3.91589e-7 | dry-run 98, unset 11 | 2 | 1 |
| Ockham | 56 | 0 | 0 | 45.61 | 3 | 0 | 52 | 0.0000179837 | 3.94268e-7 | 3.94268e-7 | dry-run 51, unset 5 | 1 | 0 |
| discovery | 64 | 0 | 0 | 71.47 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 54, unset 10 | 64 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 66 | 66 | 0 | 6.72 |  |
| actualsValidation | 59 | 49 | 0 | 2.10 |  |
| fxDaily | 57 | 0 | 0 | 2.94 |  |
| quality | 68 | 8 | 1 | 55.99 | none 12 |
| snapshot | 57 | 0 | 0 | 13.72 | none 57 |
| validation | 65 | 0 | 1 | 337.12 |  |

## other

Coverage: 1542 rows, 2026-11-27T16:56:36.000Z → 2026-12-11T08:35:58.000Z, 13.7 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 46 | 0 | 0 | 68.64 | 13 | 0 | 0 | 0.000013837 | 2.01599e-7 | 2.01599e-7 | unset 46 | 33 | 8 |
| learn | 239 | 0 | 1 | 299.97 | 21 | 0 | 208 | 0 | 0 | 0 | unset 239 | 9 | 21 |
| sampler | 286 | 85 | 1 | 624.96 | 248 | 0 | 6 | 0 | 0 | 0 | unset 286 | 26 | 248 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 3 | 0 | 0 | 287.53 |  |
| easy | 405 | 4 | 0 | 607.50 |  |
| industry | 52 | 0 | 0 | 32.81 |  |
| location | 32 | 0 | 0 | 20.72 |  |
| scorer | 433 | 402 | 1 | 320.36 |  |
| worldUncertaintyIndex | 46 | 0 | 0 | 0.19 |  |

## rocket

Coverage: 2422 rows, 2026-11-27T17:02:08.000Z → 2026-12-11T07:51:11.000Z, 13.6 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 595 | 0 | 1 | 876.70 | 17 | 0 | 553 | 0 | 0 | 0 | dry-run 540, fallback-no-table 1, unset 54 | 24 | 17 |
| sampler | 1555 | 102 | 7 | 2021.21 | 1436 | 0 | 24 | 0 | 0 | 0 | dry-run 1369, fallback-no-table 1, unset 185 | 85 | 1436 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 272 | 2 | 1 | 319.34 | samples 256 |

## sloth

Coverage: 3936 rows, 2026-11-27T17:03:58.000Z → 2026-12-11T08:38:46.000Z, 13.6 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 118 | 0 | 0 | 67.84 | 0 | 0 | 91 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 93, unset 10 | 27 | 0 |
| Forests | 575 | 0 | 0 | 503.37 | 198 | 0 | 371 | 0.00324744 | 0.0000064514 | 0.0000064514 | dry-run 58, fallback-ineligible 448, unset 69 | 6 | 11 |
| IntelligentDesign | 126 | 0 | 1 | 271.76 | 30 | 0 | 0 | 0.0000464005 | 1.7074e-7 | 1.71645e-7 | dry-run 13, fallback-ineligible 103, unset 10 | 95 | 10 |
| Lamarck | 240 | 0 | 0 | 214.27 | 16 | 0 | 217 | 0.000160971 | 7.51266e-7 | 7.51266e-7 | dry-run 34, fallback-ineligible 177, unset 29 | 7 | 0 |
| Ockham | 126 | 0 | 1 | 104.91 | 32 | 0 | 92 | 0.000182623 | 0.00000174078 | 0.00000174514 | dry-run 14, fallback-ineligible 97, unset 15 | 1 | 3 |
| discovery | 133 | 0 | 0 | 145.69 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 106, unset 15 | 133 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 652 | 18 | 4 | 891.35 | 591 | 0 | 22 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 515, unset 70 | 34 | 591 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 135 | 0 | 0 | 26.95 |  |
| exchange | 122 | 0 | 1 | 31.02 |  |
| fx | 121 | 0 | 0 | 44.71 |  |
| industry | 119 | 0 | 0 | 75.88 |  |
| location | 142 | 1 | 1 | 92.07 |  |
| team | 386 | 2 | 2 | 455.39 | none 6, samples 358 |
| team-ID | 124 | 0 | 0 | 85.62 |  |
| team-backprop | 117 | 0 | 0 | 18.59 |  |
| team-discovery | 126 | 0 | 0 | 49.23 | none 17 |
| team-forests | 132 | 0 | 0 | 0.53 |  |
| team-lamarck | 119 | 0 | 0 | 93.22 |  |
| team-ockham | 113 | 0 | 0 | 0.45 |  |
| team-terminal | 131 | 0 | 0 | 8.68 | samples 109 |
