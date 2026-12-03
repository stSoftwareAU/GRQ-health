# Producer return (producer-return-v1)

Generated: 2026-12-03T12:55:07.000Z | GRQ version: 1.2.117 | Window: 28 days | Half-life: 7 days

Coverage: 3724 rows, 2026-11-27T16:56:36.000Z → 2026-12-03T11:44:38.000Z, 5.8 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-03T11:12:50.000Z | 2128 | 0.07 | 0.992991 |

## Pool weights

### elephant

Derived: too little evidence: 5.6 days of coverage (minimum 7)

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

Derived: too little evidence: 5.7 days of coverage (minimum 7)

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

### sloth

Derived: too little evidence: 5.8 days of coverage (minimum 7)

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

Follow: not eligible: 5.6 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 5.7 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 5.8 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 361 rows, 2026-11-27T17:45:00.000Z → 2026-12-03T07:00:14.000Z, 5.6 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 23 | 0 | 0 | 14.31 | 0 | 0 | 0 | 0 | dry-run 20, unset 3 | 7 | 0 |
| Forests | 72 | 0 | 1 | 62.52 | 32 | 0.000369229 | 0.00000590591 | 0.00000592703 | dry-run 60, unset 12 | 2 | 2 |
| IntelligentDesign | 20 | 0 | 0 | 46.03 | 13 | 0.0000160237 | 3.48095e-7 | 3.48095e-7 | dry-run 15, unset 5 | 7 | 9 |
| Lamarck | 52 | 0 | 0 | 44.26 | 10 | 0.0000226018 | 5.10651e-7 | 5.10651e-7 | dry-run 41, unset 11 | 2 | 1 |
| Ockham | 21 | 0 | 0 | 17.84 | 3 | 0.0000179837 | 0.00000100829 | 0.00000100829 | dry-run 16, unset 5 | 1 | 0 |
| discovery | 27 | 0 | 0 | 30.47 | 0 | 0 | 0 | 0 | dry-run 17, unset 10 | 27 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 31 | 2.99 |
| actualsValidation | 21 | 0.49 |
| fxDaily | 21 | 1.25 |
| quality | 27 | 29.21 |
| snapshot | 18 | 4.42 |
| validation | 28 | 140.01 |

## other

Coverage: 688 rows, 2026-11-27T16:56:36.000Z → 2026-12-03T11:12:50.000Z, 5.8 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 27 | 0 | 0 | 39.40 | 9 | 0.00001156 | 2.93412e-7 | 2.93412e-7 | unset 27 | 18 | 5 |
| learn | 97 | 0 | 1 | 130.18 | 12 | 0 | 0 | 0 | unset 97 | 9 | 12 |
| sampler | 152 | 16 | 0 | 308.42 | 129 | 0 | 0 | 0 | unset 152 | 19 | 129 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 165 | 247.58 |
| industry | 25 | 15.56 |
| location | 20 | 12.94 |
| scorer | 178 | 130.91 |
| worldUncertaintyIndex | 24 | 0.09 |

## rocket

Coverage: 1033 rows, 2026-11-27T17:02:08.000Z → 2026-12-03T10:42:01.000Z, 5.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 234 | 0 | 1 | 350.46 | 7 | 0 | 0 | 0 | dry-run 180, unset 54 | 22 | 7 |
| sampler | 688 | 2 | 5 | 867.31 | 585 | 0 | 0 | 0 | dry-run 502, fallback-no-table 1, unset 185 | 83 | 585 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 111 | 129.71 |

## sloth

Coverage: 1642 rows, 2026-11-27T17:03:58.000Z → 2026-12-03T11:44:38.000Z, 5.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 41 | 0 | 0 | 25.54 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 16, unset 10 | 9 | 0 |
| Forests | 244 | 0 | 0 | 221.45 | 147 | 0.00163951 | 0.00000740344 | 0.00000740344 | dry-run 58, fallback-ineligible 117, unset 69 | 6 | 10 |
| IntelligentDesign | 50 | 0 | 1 | 111.26 | 23 | 0.0000451594 | 4.05878e-7 | 4.08182e-7 | dry-run 13, fallback-ineligible 27, unset 10 | 26 | 6 |
| Lamarck | 109 | 0 | 0 | 103.78 | 12 | 0.000148443 | 0.00000143035 | 0.00000143035 | dry-run 34, fallback-ineligible 46, unset 29 | 7 | 0 |
| Ockham | 49 | 0 | 0 | 44.23 | 23 | 0.000163447 | 0.00000369526 | 0.00000369526 | dry-run 14, fallback-ineligible 20, unset 15 | 1 | 3 |
| discovery | 59 | 0 | 0 | 64.70 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 32, unset 15 | 59 | 0 |
| discoveryReplay | 54 | 0 | 0 | 5.57 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 30, unset 10 | 54 | 0 |
| sampler | 261 | 0 | 3 | 341.06 | 214 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 124, unset 70 | 32 | 214 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 52 | 10.40 |
| exchange | 54 | 14.09 |
| fx | 47 | 17.04 |
| industry | 44 | 28.32 |
| location | 53 | 34.25 |
| team | 169 | 199.07 |
| team-ID | 49 | 31.07 |
| team-backprop | 42 | 6.88 |
| team-discovery | 64 | 23.18 |
| team-forests | 48 | 0.18 |
| team-lamarck | 50 | 38.24 |
| team-ockham | 49 | 0.19 |
| team-terminal | 54 | 3.32 |
