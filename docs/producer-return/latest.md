# Producer return (producer-return-v1)

Generated: 2026-12-04T01:12:37.000Z | GRQ version: 1.2.119 | Window: 28 days | Half-life: 7 days

Coverage: 4093 rows, 2026-11-27T16:56:36.000Z → 2026-12-03T23:46:01.000Z, 6.3 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-03T23:46:01.000Z | 2322 | 0.06 | 0.994063 |

## Pool weights

### elephant

Derived: too little evidence: 6.0 days of coverage (minimum 7)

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

Derived: too little evidence: 6.3 days of coverage (minimum 7)

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

### sloth

Derived: too little evidence: 6.3 days of coverage (minimum 7)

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

Follow: not eligible: 6.0 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 6.3 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 6.3 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 387 rows, 2026-11-27T17:45:00.000Z → 2026-12-03T18:10:22.000Z, 6.0 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 27 | 0 | 0 | 16.47 | 0 | 0 | 0 | 0 | dry-run 24, unset 3 | 7 | 0 |
| Forests | 77 | 0 | 1 | 66.77 | 36 | 0.000538959 | 0.00000807174 | 0.00000810064 | dry-run 65, unset 12 | 2 | 2 |
| IntelligentDesign | 22 | 0 | 0 | 51.39 | 14 | 0.0000160237 | 3.11775e-7 | 3.11775e-7 | dry-run 17, unset 5 | 8 | 10 |
| Lamarck | 55 | 0 | 0 | 46.68 | 10 | 0.0000226018 | 4.84175e-7 | 4.84175e-7 | dry-run 44, unset 11 | 2 | 1 |
| Ockham | 21 | 0 | 0 | 17.84 | 3 | 0.0000179837 | 0.00000100829 | 0.00000100829 | dry-run 16, unset 5 | 1 | 0 |
| discovery | 30 | 0 | 0 | 34.00 | 0 | 0 | 0 | 0 | dry-run 20, unset 10 | 30 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 32 | 3.01 |
| actualsValidation | 22 | 0.50 |
| fxDaily | 23 | 1.32 |
| quality | 28 | 30.12 |
| snapshot | 20 | 5.03 |
| validation | 30 | 153.43 |

## other

Coverage: 758 rows, 2026-11-27T16:56:36.000Z → 2026-12-03T23:25:52.000Z, 6.3 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 31 | 0 | 0 | 46.62 | 12 | 0.000013837 | 2.96791e-7 | 2.96791e-7 | unset 31 | 19 | 7 |
| learn | 104 | 0 | 1 | 138.66 | 13 | 0 | 0 | 0 | unset 104 | 9 | 13 |
| sampler | 161 | 21 | 0 | 326.97 | 137 | 0 | 0 | 0 | unset 161 | 20 | 137 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 189 | 283.59 |
| industry | 28 | 17.49 |
| location | 21 | 13.58 |
| scorer | 196 | 147.43 |
| worldUncertaintyIndex | 28 | 0.11 |

## rocket

Coverage: 1120 rows, 2026-11-27T17:02:08.000Z → 2026-12-03T23:37:28.000Z, 6.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 255 | 0 | 1 | 380.45 | 10 | 0 | 0 | 0 | dry-run 201, unset 54 | 23 | 10 |
| sampler | 740 | 2 | 5 | 933.23 | 636 | 0 | 0 | 0 | dry-run 554, fallback-no-table 1, unset 185 | 83 | 636 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 125 | 146.21 |

## sloth

Coverage: 1828 rows, 2026-11-27T17:03:58.000Z → 2026-12-03T23:46:01.000Z, 6.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 47 | 0 | 0 | 27.95 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 22, unset 10 | 9 | 0 |
| Forests | 270 | 0 | 0 | 246.56 | 168 | 0.00250535 | 0.0000101612 | 0.0000101612 | dry-run 58, fallback-ineligible 143, unset 69 | 6 | 11 |
| IntelligentDesign | 54 | 0 | 1 | 120.27 | 25 | 0.0000459409 | 3.81968e-7 | 3.84214e-7 | dry-run 13, fallback-ineligible 31, unset 10 | 28 | 7 |
| Lamarck | 125 | 0 | 0 | 117.55 | 12 | 0.000148443 | 0.0000012628 | 0.0000012628 | dry-run 34, fallback-ineligible 62, unset 29 | 7 | 0 |
| Ockham | 55 | 0 | 0 | 49.74 | 23 | 0.000163447 | 0.00000328587 | 0.00000328587 | dry-run 14, fallback-ineligible 26, unset 15 | 1 | 3 |
| discovery | 69 | 0 | 0 | 75.73 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 42, unset 15 | 69 | 0 |
| discoveryReplay | 61 | 0 | 0 | 6.29 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 37, unset 10 | 61 | 0 |
| sampler | 290 | 0 | 3 | 378.14 | 243 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 153, unset 70 | 32 | 243 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 55 | 10.98 |
| exchange | 64 | 16.69 |
| fx | 51 | 18.52 |
| industry | 52 | 33.57 |
| location | 60 | 38.86 |
| team | 182 | 214.28 |
| team-ID | 54 | 34.60 |
| team-backprop | 46 | 7.51 |
| team-discovery | 69 | 25.47 |
| team-forests | 53 | 0.20 |
| team-lamarck | 60 | 46.17 |
| team-ockham | 52 | 0.20 |
| team-terminal | 59 | 3.70 |
