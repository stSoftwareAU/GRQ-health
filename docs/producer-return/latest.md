# Producer return (producer-return-v1)

Generated: 2026-12-01T10:57:29.000Z | GRQ version: 1.2.107 | Window: 28 days | Half-life: 7 days

Coverage: 2337 rows, 2026-11-27T16:56:36.000Z → 2026-12-01T10:06:11.000Z, 3.7 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-01T08:55:52.000Z | 1324 | 0.08 | 0.991672 |

## Pool weights

### elephant

Derived: too little evidence: 3.5 days of coverage (minimum 7)

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 10 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 10 |
| Lamarck | 2 | 20 | 20 |
| Backprop | 1 | 10 | 10 |
| Forests | 3 | 30 | 30 |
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

Derived: too little evidence: 3.6 days of coverage (minimum 7)

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

### sloth

Derived: too little evidence: 3.7 days of coverage (minimum 7)

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| sampler | 5 | 50 | 50 |
| discovery | 1 | 10 | 10 |
| team | 1 | 10 | 10 |
| team-ID | 1 | 10 | 10 |
| team-discovery | 1 | 10 | 10 |
| team-terminal | 1 | 10 | 10 |
| team-lamarck | 1 | 10 | 10 |
| team-backprop | 1 | 10 | 10 |
| team-forests | 1 | 10 | 10 |
| team-ockham | 1 | 10 | 10 |
| IntelligentDesign | 1 | 10 | 10 |
| Lamarck | 2 | 20 | 20 |
| Backprop | 1 | 10 | 10 |
| Forests | 4 | 40 | 40 |
| Ockham | 1 | 10 | 10 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 10 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: not eligible: 3.5 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 3.6 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 3.7 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 226 rows, 2026-11-27T17:45:00.000Z → 2026-12-01T06:18:06.000Z, 3.5 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 15 | 0 | 0 | 9.82 | 0 | 0 | 0 | 0 | dry-run 12, unset 3 | 6 | 0 |
| Forests | 46 | 0 | 1 | 39.31 | 16 | 0.00014562 | 0.00000370445 | 0.00000371885 | dry-run 34, unset 12 | 2 | 1 |
| IntelligentDesign | 12 | 0 | 0 | 29.23 | 6 | 0.0000144213 | 4.93304e-7 | 4.93304e-7 | dry-run 7, unset 5 | 6 | 3 |
| Lamarck | 33 | 0 | 0 | 27.55 | 8 | 0.0000117753 | 4.27381e-7 | 4.27381e-7 | dry-run 22, unset 11 | 2 | 1 |
| Ockham | 9 | 0 | 0 | 7.60 | 3 | 0.0000179837 | 0.00000236696 | 0.00000236696 | dry-run 4, unset 5 | 1 | 0 |
| discovery | 18 | 0 | 0 | 19.83 | 0 | 0 | 0 | 0 | dry-run 8, unset 10 | 18 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 19 | 2.27 |
| actualsValidation | 13 | 0.24 |
| fxDaily | 16 | 0.85 |
| quality | 18 | 24.50 |
| snapshot | 11 | 2.03 |
| validation | 16 | 79.44 |

## other

Coverage: 430 rows, 2026-11-27T16:56:36.000Z → 2026-12-01T08:55:52.000Z, 3.7 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 17 | 0 | 0 | 23.38 | 5 | 0.00000769925 | 3.29305e-7 | 3.29305e-7 | unset 17 | 12 | 2 |
| learn | 58 | 0 | 1 | 81.82 | 5 | 0 | 0 | 0 | unset 58 | 9 | 5 |
| sampler | 96 | 1 | 0 | 193.85 | 77 | 0 | 0 | 0 | unset 96 | 18 | 77 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 105 | 157.55 |
| industry | 15 | 9.34 |
| location | 12 | 7.73 |
| scorer | 111 | 81.07 |
| worldUncertaintyIndex | 16 | 0.06 |

## rocket

Coverage: 645 rows, 2026-11-27T17:02:08.000Z → 2026-12-01T06:53:04.000Z, 3.6 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 141 | 0 | 1 | 211.33 | 5 | 0 | 0 | 0 | dry-run 87, unset 54 | 22 | 5 |
| sampler | 435 | 1 | 5 | 548.00 | 340 | 0 | 0 | 0 | dry-run 249, fallback-no-table 1, unset 185 | 83 | 340 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 69 | 80.22 |

## sloth

Coverage: 1036 rows, 2026-11-27T17:03:58.000Z → 2026-12-01T10:06:11.000Z, 3.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 31 | 0 | 0 | 19.68 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 6, unset 10 | 8 | 0 |
| Forests | 150 | 0 | 0 | 138.17 | 93 | 0.00113331 | 0.0000082023 | 0.0000082023 | dry-run 58, fallback-ineligible 23, unset 69 | 6 | 4 |
| IntelligentDesign | 28 | 0 | 1 | 62.07 | 12 | 0.000026326 | 4.24166e-7 | 4.26128e-7 | dry-run 13, fallback-ineligible 5, unset 10 | 15 | 2 |
| Lamarck | 71 | 0 | 0 | 69.88 | 8 | 0.000111164 | 0.00000159079 | 0.00000159079 | dry-run 34, fallback-ineligible 8, unset 29 | 7 | 0 |
| Ockham | 31 | 0 | 0 | 27.93 | 22 | 0.000163447 | 0.00000585296 | 0.00000585296 | dry-run 14, fallback-ineligible 2, unset 15 | 1 | 2 |
| discovery | 35 | 0 | 0 | 38.56 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 8, unset 15 | 35 | 0 |
| discoveryReplay | 32 | 0 | 0 | 3.27 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 8, unset 10 | 32 | 0 |
| sampler | 163 | 0 | 3 | 212.33 | 123 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 26, unset 70 | 32 | 123 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 26 | 5.31 |
| exchange | 37 | 9.95 |
| fx | 31 | 11.12 |
| industry | 31 | 20.13 |
| location | 38 | 24.55 |
| team | 103 | 120.29 |
| team-ID | 34 | 20.30 |
| team-backprop | 24 | 3.78 |
| team-discovery | 44 | 15.28 |
| team-forests | 31 | 0.11 |
| team-lamarck | 32 | 24.53 |
| team-ockham | 33 | 0.12 |
| team-terminal | 31 | 1.65 |
