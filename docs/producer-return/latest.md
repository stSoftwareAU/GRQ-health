# Producer return (producer-return-v1)

Generated: 2026-12-01T23:49:23.000Z | GRQ version: 1.2.110 | Window: 28 days | Half-life: 7 days

Coverage: 2718 rows, 2026-11-27T16:56:36.000Z → 2026-12-01T22:27:00.000Z, 4.2 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-01T22:27:00.000Z | 1522 | 0.06 | 0.994351 |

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

Derived: too little evidence: 4.2 days of coverage (minimum 7)

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

### sloth

Derived: too little evidence: 4.2 days of coverage (minimum 7)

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

Follow: not eligible: 4.2 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 4.2 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 255 rows, 2026-11-27T17:45:00.000Z → 2026-12-01T14:02:23.000Z, 3.8 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 16 | 0 | 0 | 10.64 | 0 | 0 | 0 | 0 | dry-run 13, unset 3 | 7 | 0 |
| Forests | 51 | 0 | 1 | 43.54 | 18 | 0.000183219 | 0.00000420841 | 0.00000422517 | dry-run 39, unset 12 | 2 | 1 |
| IntelligentDesign | 13 | 0 | 0 | 30.97 | 7 | 0.0000144213 | 4.65642e-7 | 4.65642e-7 | dry-run 8, unset 5 | 6 | 4 |
| Lamarck | 35 | 0 | 0 | 29.27 | 9 | 0.0000176237 | 6.02115e-7 | 6.02115e-7 | dry-run 24, unset 11 | 2 | 1 |
| Ockham | 10 | 0 | 0 | 8.43 | 3 | 0.0000179837 | 0.00000213301 | 0.00000213301 | dry-run 5, unset 5 | 1 | 0 |
| discovery | 22 | 0 | 0 | 24.57 | 0 | 0 | 0 | 0 | dry-run 12, unset 10 | 22 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 22 | 2.35 |
| actualsValidation | 16 | 0.30 |
| fxDaily | 16 | 0.85 |
| quality | 20 | 27.39 |
| snapshot | 15 | 3.50 |
| validation | 19 | 96.40 |

## other

Coverage: 500 rows, 2026-11-27T16:56:36.000Z → 2026-12-01T22:27:00.000Z, 4.2 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 21 | 0 | 0 | 30.33 | 6 | 0.00000769925 | 2.53835e-7 | 2.53835e-7 | unset 21 | 15 | 3 |
| learn | 64 | 0 | 1 | 89.37 | 5 | 0 | 0 | 0 | unset 64 | 9 | 5 |
| sampler | 110 | 4 | 0 | 220.67 | 90 | 0 | 0 | 0 | unset 110 | 18 | 90 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 123 | 184.56 |
| industry | 18 | 11.22 |
| location | 13 | 8.39 |
| scorer | 133 | 97.40 |
| worldUncertaintyIndex | 18 | 0.07 |

## rocket

Coverage: 733 rows, 2026-11-27T17:02:08.000Z → 2026-12-01T20:39:34.000Z, 4.2 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 154 | 0 | 1 | 229.74 | 5 | 0 | 0 | 0 | dry-run 100, unset 54 | 22 | 5 |
| sampler | 496 | 1 | 5 | 624.28 | 400 | 0 | 0 | 0 | dry-run 310, fallback-no-table 1, unset 185 | 83 | 400 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 83 | 96.82 |

## sloth

Coverage: 1230 rows, 2026-11-27T17:03:58.000Z → 2026-12-01T21:42:24.000Z, 4.2 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 34 | 0 | 0 | 21.64 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 9, unset 10 | 9 | 0 |
| Forests | 183 | 0 | 0 | 167.01 | 109 | 0.00125377 | 0.00000750736 | 0.00000750736 | dry-run 58, fallback-ineligible 56, unset 69 | 6 | 5 |
| IntelligentDesign | 36 | 0 | 1 | 79.91 | 17 | 0.0000362674 | 4.53837e-7 | 4.56033e-7 | dry-run 13, fallback-ineligible 13, unset 10 | 18 | 3 |
| Lamarck | 79 | 0 | 0 | 77.20 | 9 | 0.0001149 | 0.00000148835 | 0.00000148835 | dry-run 34, fallback-ineligible 16, unset 29 | 7 | 0 |
| Ockham | 40 | 0 | 0 | 35.84 | 22 | 0.000163447 | 0.00000455994 | 0.00000455994 | dry-run 14, fallback-ineligible 11, unset 15 | 1 | 2 |
| discovery | 45 | 0 | 0 | 49.59 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 18, unset 15 | 45 | 0 |
| discoveryReplay | 38 | 0 | 0 | 3.80 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 14, unset 10 | 38 | 0 |
| sampler | 192 | 0 | 3 | 249.24 | 151 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 55, unset 70 | 32 | 151 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 38 | 7.51 |
| exchange | 39 | 10.45 |
| fx | 36 | 13.20 |
| industry | 36 | 23.28 |
| location | 41 | 26.51 |
| team | 115 | 134.37 |
| team-ID | 41 | 25.47 |
| team-backprop | 31 | 4.75 |
| team-discovery | 51 | 17.82 |
| team-forests | 41 | 0.15 |
| team-lamarck | 38 | 28.69 |
| team-ockham | 37 | 0.14 |
| team-terminal | 39 | 2.36 |
