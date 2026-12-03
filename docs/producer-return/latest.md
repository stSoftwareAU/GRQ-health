# Producer return (producer-return-v1)

Generated: 2026-12-03T18:59:00.000Z | GRQ version: 1.2.117 | Window: 28 days | Half-life: 7 days

Coverage: 3892 rows, 2026-11-27T16:56:36.000Z → 2026-12-03T18:10:22.000Z, 6.1 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-03T18:10:22.000Z | 2205 | 0.03 | 0.996661 |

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

Derived: too little evidence: 6.0 days of coverage (minimum 7)

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

### sloth

Derived: too little evidence: 6.0 days of coverage (minimum 7)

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

Follow: not eligible: 6.0 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 6.0 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 375 rows, 2026-11-27T17:45:00.000Z → 2026-12-03T18:10:22.000Z, 6.0 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 24 | 0 | 0 | 14.57 | 0 | 0 | 0 | 0 | dry-run 21, unset 3 | 7 | 0 |
| Forests | 74 | 0 | 1 | 64.22 | 34 | 0.000449863 | 0.00000700503 | 0.00000703036 | dry-run 62, unset 12 | 2 | 2 |
| IntelligentDesign | 20 | 0 | 0 | 46.03 | 13 | 0.0000160237 | 3.48095e-7 | 3.48095e-7 | dry-run 15, unset 5 | 7 | 9 |
| Lamarck | 55 | 0 | 0 | 46.68 | 10 | 0.0000226018 | 4.84175e-7 | 4.84175e-7 | dry-run 44, unset 11 | 2 | 1 |
| Ockham | 21 | 0 | 0 | 17.84 | 3 | 0.0000179837 | 0.00000100829 | 0.00000100829 | dry-run 16, unset 5 | 1 | 0 |
| discovery | 29 | 0 | 0 | 32.73 | 0 | 0 | 0 | 0 | dry-run 19, unset 10 | 29 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 32 | 3.01 |
| actualsValidation | 22 | 0.50 |
| fxDaily | 23 | 1.32 |
| quality | 28 | 30.12 |
| snapshot | 19 | 4.66 |
| validation | 28 | 140.01 |

## other

Coverage: 716 rows, 2026-11-27T16:56:36.000Z → 2026-12-03T14:29:38.000Z, 5.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 29 | 0 | 0 | 44.34 | 11 | 0.000013837 | 3.12085e-7 | 3.12085e-7 | unset 29 | 18 | 6 |
| learn | 97 | 0 | 1 | 130.18 | 12 | 0 | 0 | 0 | unset 97 | 9 | 12 |
| sampler | 154 | 16 | 0 | 311.40 | 131 | 0 | 0 | 0 | unset 154 | 19 | 131 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 177 | 265.58 |
| industry | 27 | 16.79 |
| location | 20 | 12.94 |
| scorer | 187 | 138.74 |
| worldUncertaintyIndex | 25 | 0.09 |

## rocket

Coverage: 1061 rows, 2026-11-27T17:02:08.000Z → 2026-12-03T15:53:44.000Z, 6.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 239 | 0 | 1 | 357.05 | 8 | 0 | 0 | 0 | dry-run 185, unset 54 | 22 | 8 |
| sampler | 704 | 2 | 5 | 887.42 | 601 | 0 | 0 | 0 | dry-run 518, fallback-no-table 1, unset 185 | 83 | 601 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 118 | 138.00 |

## sloth

Coverage: 1740 rows, 2026-11-27T17:03:58.000Z → 2026-12-03T16:58:23.000Z, 6.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 45 | 0 | 0 | 27.35 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 20, unset 10 | 9 | 0 |
| Forests | 260 | 0 | 0 | 237.16 | 160 | 0.00212098 | 0.00000894338 | 0.00000894338 | dry-run 58, fallback-ineligible 133, unset 69 | 6 | 10 |
| IntelligentDesign | 51 | 0 | 1 | 113.10 | 24 | 0.0000459409 | 4.06206e-7 | 4.08627e-7 | dry-run 13, fallback-ineligible 28, unset 10 | 26 | 6 |
| Lamarck | 116 | 0 | 0 | 109.59 | 12 | 0.000148443 | 0.00000135449 | 0.00000135449 | dry-run 34, fallback-ineligible 53, unset 29 | 7 | 0 |
| Ockham | 53 | 0 | 0 | 48.07 | 23 | 0.000163447 | 0.00000340029 | 0.00000340029 | dry-run 14, fallback-ineligible 24, unset 15 | 1 | 3 |
| discovery | 66 | 0 | 0 | 72.32 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 39, unset 15 | 66 | 0 |
| discoveryReplay | 55 | 0 | 0 | 5.65 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 31, unset 10 | 55 | 0 |
| sampler | 275 | 0 | 3 | 358.84 | 228 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 138, unset 70 | 32 | 228 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 53 | 10.59 |
| exchange | 59 | 15.34 |
| fx | 50 | 18.17 |
| industry | 45 | 28.89 |
| location | 57 | 36.89 |
| team | 172 | 202.64 |
| team-ID | 53 | 34.09 |
| team-backprop | 45 | 7.24 |
| team-discovery | 69 | 25.47 |
| team-forests | 51 | 0.19 |
| team-lamarck | 56 | 42.98 |
| team-ockham | 52 | 0.20 |
| team-terminal | 57 | 3.48 |
