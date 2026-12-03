# Producer return (producer-return-v1)

Generated: 2026-12-03T06:54:42.000Z | GRQ version: 1.2.115 | Window: 28 days | Half-life: 7 days

Coverage: 3541 rows, 2026-11-27T16:56:36.000Z → 2026-12-03T05:46:32.000Z, 5.5 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-03T05:46:32.000Z | 2018 | 0.05 | 0.995324 |

## Pool weights

### elephant

Derived: too little evidence: 5.4 days of coverage (minimum 7)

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

Derived: too little evidence: 5.5 days of coverage (minimum 7)

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

### sloth

Derived: too little evidence: 5.5 days of coverage (minimum 7)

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

Follow: not eligible: 5.4 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 5.5 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 5.5 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 341 rows, 2026-11-27T17:45:00.000Z → 2026-12-03T04:06:51.000Z, 5.4 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 21 | 0 | 0 | 13.46 | 0 | 0 | 0 | 0 | dry-run 18, unset 3 | 7 | 0 |
| Forests | 69 | 0 | 1 | 59.95 | 30 | 0.000360132 | 0.00000600739 | 0.0000060291 | dry-run 57, unset 12 | 2 | 2 |
| IntelligentDesign | 20 | 0 | 0 | 46.03 | 13 | 0.0000160237 | 3.48095e-7 | 3.48095e-7 | dry-run 15, unset 5 | 7 | 9 |
| Lamarck | 50 | 0 | 0 | 41.94 | 10 | 0.0000226018 | 5.38951e-7 | 5.38951e-7 | dry-run 39, unset 11 | 2 | 1 |
| Ockham | 17 | 0 | 0 | 14.53 | 3 | 0.0000179837 | 0.000001238 | 0.000001238 | dry-run 12, unset 5 | 1 | 0 |
| discovery | 26 | 0 | 0 | 29.13 | 0 | 0 | 0 | 0 | dry-run 16, unset 10 | 26 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 29 | 2.93 |
| actualsValidation | 20 | 0.46 |
| fxDaily | 20 | 1.06 |
| quality | 26 | 29.20 |
| snapshot | 17 | 4.17 |
| validation | 26 | 130.77 |

## other

Coverage: 657 rows, 2026-11-27T16:56:36.000Z → 2026-12-03T03:30:19.000Z, 5.4 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 27 | 0 | 0 | 39.40 | 9 | 0.00001156 | 2.93412e-7 | 2.93412e-7 | unset 27 | 18 | 5 |
| learn | 90 | 0 | 1 | 121.70 | 10 | 0 | 0 | 0 | unset 90 | 9 | 10 |
| sampler | 142 | 8 | 0 | 286.23 | 121 | 0 | 0 | 0 | unset 142 | 18 | 121 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 165 | 247.58 |
| industry | 25 | 15.56 |
| location | 18 | 11.63 |
| scorer | 167 | 122.27 |
| worldUncertaintyIndex | 23 | 0.09 |

## rocket

Coverage: 989 rows, 2026-11-27T17:02:08.000Z → 2026-12-03T05:46:32.000Z, 5.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 221 | 0 | 1 | 329.93 | 6 | 0 | 0 | 0 | dry-run 167, unset 54 | 22 | 6 |
| sampler | 657 | 2 | 5 | 826.80 | 554 | 0 | 0 | 0 | dry-run 471, fallback-no-table 1, unset 185 | 83 | 554 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 111 | 129.71 |

## sloth

Coverage: 1554 rows, 2026-11-27T17:03:58.000Z → 2026-12-03T05:11:44.000Z, 5.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 39 | 0 | 0 | 24.38 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 14, unset 10 | 9 | 0 |
| Forests | 234 | 0 | 0 | 212.37 | 138 | 0.00145976 | 0.00000687377 | 0.00000687377 | dry-run 58, fallback-ineligible 107, unset 69 | 6 | 9 |
| IntelligentDesign | 49 | 0 | 1 | 108.71 | 23 | 0.0000451594 | 4.15427e-7 | 4.1771e-7 | dry-run 13, fallback-ineligible 26, unset 10 | 25 | 6 |
| Lamarck | 100 | 0 | 0 | 94.74 | 11 | 0.000147143 | 0.0000015531 | 0.0000015531 | dry-run 34, fallback-ineligible 37, unset 29 | 7 | 0 |
| Ockham | 48 | 0 | 0 | 43.41 | 23 | 0.000163447 | 0.00000376556 | 0.00000376556 | dry-run 14, fallback-ineligible 19, unset 15 | 1 | 3 |
| discovery | 57 | 0 | 0 | 62.62 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 30, unset 15 | 57 | 0 |
| discoveryReplay | 49 | 0 | 0 | 5.12 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 25, unset 10 | 49 | 0 |
| sampler | 246 | 0 | 3 | 321.67 | 199 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 109, unset 70 | 32 | 199 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 49 | 9.81 |
| exchange | 50 | 13.23 |
| fx | 44 | 16.11 |
| industry | 42 | 26.97 |
| location | 50 | 32.31 |
| team | 159 | 187.22 |
| team-ID | 47 | 29.81 |
| team-backprop | 39 | 6.38 |
| team-discovery | 61 | 21.88 |
| team-forests | 47 | 0.18 |
| team-lamarck | 47 | 35.86 |
| team-ockham | 46 | 0.18 |
| team-terminal | 51 | 3.04 |
