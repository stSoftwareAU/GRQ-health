# Producer return (producer-return-v1)

Generated: 2026-12-01T17:23:24.000Z | GRQ version: 1.2.109 | Window: 28 days | Half-life: 7 days

Coverage: 2537 rows, 2026-11-27T16:56:36.000Z → 2026-12-01T16:02:17.000Z, 4.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-01T16:02:17.000Z | 1447 | 0.06 | 0.994438 |

## Pool weights

### elephant

Derived: too little evidence: 3.8 days of coverage (minimum 7)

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

Derived: too little evidence: 4.0 days of coverage (minimum 7)

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

### sloth

Derived: too little evidence: 3.9 days of coverage (minimum 7)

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

Follow: not eligible: 3.8 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 4.0 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 3.9 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 240 rows, 2026-11-27T17:45:00.000Z → 2026-12-01T14:02:23.000Z, 3.8 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 15 | 0 | 0 | 9.82 | 0 | 0 | 0 | 0 | dry-run 12, unset 3 | 6 | 0 |
| Forests | 50 | 0 | 1 | 42.70 | 18 | 0.000183219 | 0.00000429093 | 0.00000430738 | dry-run 38, unset 12 | 2 | 1 |
| IntelligentDesign | 13 | 0 | 0 | 30.97 | 7 | 0.0000144213 | 4.65642e-7 | 4.65642e-7 | dry-run 8, unset 5 | 6 | 4 |
| Lamarck | 35 | 0 | 0 | 29.27 | 9 | 0.0000176237 | 6.02115e-7 | 6.02115e-7 | dry-run 24, unset 11 | 2 | 1 |
| Ockham | 9 | 0 | 0 | 7.60 | 3 | 0.0000179837 | 0.00000236696 | 0.00000236696 | dry-run 4, unset 5 | 1 | 0 |
| discovery | 19 | 0 | 0 | 21.02 | 0 | 0 | 0 | 0 | dry-run 9, unset 10 | 19 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 19 | 2.27 |
| actualsValidation | 15 | 0.28 |
| fxDaily | 16 | 0.85 |
| quality | 19 | 27.37 |
| snapshot | 12 | 2.21 |
| validation | 18 | 89.35 |

## other

Coverage: 467 rows, 2026-11-27T16:56:36.000Z → 2026-12-01T15:10:54.000Z, 3.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 19 | 0 | 0 | 27.04 | 5 | 0.00000769925 | 2.84777e-7 | 2.84777e-7 | unset 19 | 14 | 2 |
| learn | 64 | 0 | 1 | 89.37 | 5 | 0 | 0 | 0 | unset 64 | 9 | 5 |
| sampler | 100 | 1 | 0 | 209.50 | 80 | 0 | 0 | 0 | unset 100 | 18 | 80 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 117 | 175.56 |
| industry | 16 | 9.92 |
| location | 12 | 7.73 |
| scorer | 123 | 89.37 |
| worldUncertaintyIndex | 16 | 0.06 |

## rocket

Coverage: 706 rows, 2026-11-27T17:02:08.000Z → 2026-12-01T16:02:17.000Z, 4.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 151 | 0 | 1 | 225.38 | 5 | 0 | 0 | 0 | dry-run 97, unset 54 | 22 | 5 |
| sampler | 479 | 1 | 5 | 602.72 | 383 | 0 | 0 | 0 | dry-run 293, fallback-no-table 1, unset 185 | 83 | 383 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 76 | 88.54 |

## sloth

Coverage: 1124 rows, 2026-11-27T17:03:58.000Z → 2026-12-01T15:19:05.000Z, 3.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 32 | 0 | 0 | 20.04 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 7, unset 10 | 8 | 0 |
| Forests | 169 | 0 | 0 | 154.59 | 97 | 0.00116555 | 0.00000753966 | 0.00000753966 | dry-run 58, fallback-ineligible 42, unset 69 | 6 | 4 |
| IntelligentDesign | 32 | 0 | 1 | 70.89 | 15 | 0.0000333366 | 4.70276e-7 | 4.72533e-7 | dry-run 13, fallback-ineligible 9, unset 10 | 16 | 3 |
| Lamarck | 76 | 0 | 0 | 74.71 | 9 | 0.0001149 | 0.000001538 | 0.000001538 | dry-run 34, fallback-ineligible 13, unset 29 | 7 | 0 |
| Ockham | 36 | 0 | 0 | 32.10 | 22 | 0.000163447 | 0.00000509186 | 0.00000509186 | dry-run 14, fallback-ineligible 7, unset 15 | 1 | 2 |
| discovery | 36 | 0 | 0 | 39.67 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 9, unset 15 | 36 | 0 |
| discoveryReplay | 36 | 0 | 0 | 3.65 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 12, unset 10 | 36 | 0 |
| sampler | 179 | 0 | 3 | 232.92 | 139 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 42, unset 70 | 32 | 139 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 34 | 6.73 |
| exchange | 39 | 10.45 |
| fx | 32 | 11.39 |
| industry | 33 | 21.33 |
| location | 39 | 25.22 |
| team | 103 | 120.29 |
| team-ID | 36 | 21.77 |
| team-backprop | 27 | 4.14 |
| team-discovery | 48 | 16.92 |
| team-forests | 33 | 0.12 |
| team-lamarck | 35 | 26.20 |
| team-ockham | 36 | 0.13 |
| team-terminal | 33 | 1.74 |
