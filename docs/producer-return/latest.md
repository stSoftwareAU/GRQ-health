# Producer return (producer-return-v1)

Generated: 2026-12-03T00:27:12.000Z | GRQ version: 1.2.115 | Window: 28 days | Half-life: 7 days

Coverage: 3402 rows, 2026-11-27T16:56:36.000Z → 2026-12-02T23:40:01.000Z, 5.3 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-02T22:58:19.000Z | 1922 | 0.06 | 0.993907 |

## Pool weights

### elephant

Derived: too little evidence: 5.0 days of coverage (minimum 7)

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

Derived: too little evidence: 5.2 days of coverage (minimum 7)

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

### sloth

Derived: too little evidence: 5.3 days of coverage (minimum 7)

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

Follow: not eligible: 5.0 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 5.2 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 5.3 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 322 rows, 2026-11-27T17:45:00.000Z → 2026-12-02T16:40:52.000Z, 5.0 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 20 | 0 | 0 | 12.71 | 0 | 0 | 0 | 0 | dry-run 17, unset 3 | 7 | 0 |
| Forests | 65 | 0 | 1 | 56.44 | 28 | 0.000339867 | 0.0000060215 | 0.00000604366 | dry-run 53, unset 12 | 2 | 1 |
| IntelligentDesign | 19 | 0 | 0 | 44.83 | 12 | 0.0000160237 | 3.57401e-7 | 3.57401e-7 | dry-run 14, unset 5 | 7 | 8 |
| Lamarck | 45 | 0 | 0 | 37.77 | 10 | 0.0000226018 | 5.98429e-7 | 5.98429e-7 | dry-run 34, unset 11 | 2 | 1 |
| Ockham | 15 | 0 | 0 | 12.75 | 3 | 0.0000179837 | 0.00000141085 | 0.00000141085 | dry-run 10, unset 5 | 1 | 0 |
| discovery | 25 | 0 | 0 | 27.98 | 0 | 0 | 0 | 0 | dry-run 15, unset 10 | 25 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 29 | 2.93 |
| actualsValidation | 19 | 0.45 |
| fxDaily | 20 | 1.06 |
| quality | 24 | 29.16 |
| snapshot | 16 | 3.79 |
| validation | 25 | 127.22 |

## other

Coverage: 623 rows, 2026-11-27T16:56:36.000Z → 2026-12-02T21:45:38.000Z, 5.2 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 24 | 0 | 0 | 36.09 | 9 | 0.00001156 | 3.20304e-7 | 3.20304e-7 | unset 24 | 15 | 5 |
| learn | 83 | 0 | 1 | 113.03 | 8 | 0 | 0 | 0 | unset 83 | 9 | 8 |
| sampler | 133 | 6 | 0 | 275.13 | 112 | 0 | 0 | 0 | unset 133 | 18 | 112 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 153 | 229.57 |
| industry | 24 | 15.00 |
| location | 17 | 10.97 |
| scorer | 167 | 122.27 |
| worldUncertaintyIndex | 22 | 0.09 |

## rocket

Coverage: 931 rows, 2026-11-27T17:02:08.000Z → 2026-12-02T21:57:28.000Z, 5.2 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 208 | 0 | 1 | 309.35 | 5 | 0 | 0 | 0 | dry-run 154, unset 54 | 22 | 5 |
| sampler | 619 | 2 | 5 | 778.03 | 516 | 0 | 0 | 0 | dry-run 433, fallback-no-table 1, unset 185 | 83 | 516 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 104 | 121.48 |

## sloth

Coverage: 1526 rows, 2026-11-27T17:03:58.000Z → 2026-12-02T23:40:01.000Z, 5.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 39 | 0 | 0 | 24.38 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 14, unset 10 | 9 | 0 |
| Forests | 229 | 0 | 0 | 208.19 | 138 | 0.00145976 | 0.00000701159 | 0.00000701159 | dry-run 58, fallback-ineligible 102, unset 69 | 6 | 9 |
| IntelligentDesign | 48 | 0 | 1 | 106.01 | 22 | 0.0000451594 | 4.2598e-7 | 4.28206e-7 | dry-run 13, fallback-ineligible 25, unset 10 | 25 | 5 |
| Lamarck | 99 | 0 | 0 | 93.94 | 11 | 0.000147143 | 0.00000156641 | 0.00000156641 | dry-run 34, fallback-ineligible 36, unset 29 | 7 | 0 |
| Ockham | 45 | 0 | 0 | 40.95 | 23 | 0.000163447 | 0.00000399101 | 0.00000399101 | dry-run 14, fallback-ineligible 16, unset 15 | 1 | 3 |
| discovery | 57 | 0 | 0 | 62.62 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 30, unset 15 | 57 | 0 |
| discoveryReplay | 48 | 0 | 0 | 5.04 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 24, unset 10 | 48 | 0 |
| sampler | 243 | 0 | 3 | 317.78 | 196 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 106, unset 70 | 32 | 196 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 49 | 9.81 |
| exchange | 49 | 12.99 |
| fx | 43 | 15.74 |
| industry | 42 | 26.97 |
| location | 50 | 32.31 |
| team | 151 | 177.81 |
| team-ID | 47 | 29.81 |
| team-backprop | 39 | 6.38 |
| team-discovery | 60 | 21.75 |
| team-forests | 46 | 0.18 |
| team-lamarck | 46 | 35.06 |
| team-ockham | 45 | 0.17 |
| team-terminal | 51 | 3.04 |
