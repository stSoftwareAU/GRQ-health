# Producer return (producer-return-v1)

Generated: 2026-12-02T05:49:26.000Z | GRQ version: 1.2.111 | Window: 28 days | Half-life: 7 days

Coverage: 2897 rows, 2026-11-27T16:56:36.000Z → 2026-12-02T05:00:26.000Z, 4.5 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-02T05:00:26.000Z | 1635 | 0.03 | 0.996636 |

## Pool weights

### elephant

Derived: too little evidence: 4.2 days of coverage (minimum 7)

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

Derived: too little evidence: 4.4 days of coverage (minimum 7)

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

### sloth

Derived: too little evidence: 4.5 days of coverage (minimum 7)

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

Follow: not eligible: 4.2 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 4.4 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 4.5 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 275 rows, 2026-11-27T17:45:00.000Z → 2026-12-01T22:30:16.000Z, 4.2 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 16 | 0 | 0 | 10.64 | 0 | 0 | 0 | 0 | dry-run 13, unset 3 | 7 | 0 |
| Forests | 55 | 0 | 1 | 47.55 | 22 | 0.000277051 | 0.00000582626 | 0.00000584866 | dry-run 43, unset 12 | 2 | 1 |
| IntelligentDesign | 16 | 0 | 0 | 36.73 | 10 | 0.0000160237 | 4.36279e-7 | 4.36279e-7 | dry-run 11, unset 5 | 6 | 6 |
| Lamarck | 38 | 0 | 0 | 31.97 | 10 | 0.0000226018 | 7.07043e-7 | 7.07043e-7 | dry-run 27, unset 11 | 2 | 1 |
| Ockham | 11 | 0 | 0 | 9.27 | 3 | 0.0000179837 | 0.00000193923 | 0.00000193923 | dry-run 6, unset 5 | 1 | 0 |
| discovery | 22 | 0 | 0 | 24.57 | 0 | 0 | 0 | 0 | dry-run 12, unset 10 | 22 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 25 | 2.43 |
| actualsValidation | 18 | 0.42 |
| fxDaily | 17 | 1.02 |
| quality | 21 | 27.40 |
| snapshot | 15 | 3.50 |
| validation | 21 | 107.33 |

## other

Coverage: 522 rows, 2026-11-27T16:56:36.000Z → 2026-12-02T02:09:00.000Z, 4.4 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 21 | 0 | 0 | 30.33 | 6 | 0.00000769925 | 2.53835e-7 | 2.53835e-7 | unset 21 | 15 | 3 |
| learn | 70 | 0 | 1 | 96.87 | 7 | 0 | 0 | 0 | unset 70 | 9 | 7 |
| sampler | 115 | 5 | 0 | 237.49 | 94 | 0 | 0 | 0 | unset 115 | 18 | 94 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 129 | 193.56 |
| industry | 21 | 13.14 |
| location | 14 | 9.02 |
| scorer | 133 | 97.40 |
| worldUncertaintyIndex | 19 | 0.07 |

## rocket

Coverage: 793 rows, 2026-11-27T17:02:08.000Z → 2026-12-02T02:55:59.000Z, 4.4 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 170 | 0 | 1 | 253.93 | 5 | 0 | 0 | 0 | dry-run 116, unset 54 | 22 | 5 |
| sampler | 533 | 2 | 5 | 670.24 | 435 | 0 | 0 | 0 | dry-run 347, fallback-no-table 1, unset 185 | 83 | 435 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 90 | 105.03 |

## sloth

Coverage: 1307 rows, 2026-11-27T17:03:58.000Z → 2026-12-02T05:00:26.000Z, 4.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 36 | 0 | 0 | 22.73 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 11, unset 10 | 9 | 0 |
| Forests | 196 | 0 | 0 | 178.97 | 117 | 0.00127995 | 0.00000715186 | 0.00000715186 | dry-run 58, fallback-ineligible 69, unset 69 | 6 | 7 |
| IntelligentDesign | 38 | 0 | 1 | 82.59 | 17 | 0.0000362674 | 4.39132e-7 | 4.41435e-7 | dry-run 13, fallback-ineligible 15, unset 10 | 20 | 3 |
| Lamarck | 83 | 0 | 0 | 80.56 | 9 | 0.0001149 | 0.00000142623 | 0.00000142623 | dry-run 34, fallback-ineligible 20, unset 29 | 7 | 0 |
| Ockham | 42 | 0 | 0 | 37.95 | 23 | 0.000163447 | 0.00000430735 | 0.00000430735 | dry-run 14, fallback-ineligible 13, unset 15 | 1 | 3 |
| discovery | 48 | 0 | 0 | 52.85 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 21, unset 15 | 48 | 0 |
| discoveryReplay | 40 | 0 | 0 | 3.92 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 16, unset 10 | 40 | 0 |
| sampler | 207 | 0 | 3 | 269.66 | 164 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 70, unset 70 | 32 | 164 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 41 | 8.17 |
| exchange | 41 | 10.81 |
| fx | 37 | 13.77 |
| industry | 38 | 24.57 |
| location | 42 | 27.15 |
| team | 125 | 146.05 |
| team-ID | 43 | 26.92 |
| team-backprop | 32 | 4.89 |
| team-discovery | 54 | 18.85 |
| team-forests | 42 | 0.16 |
| team-lamarck | 43 | 32.64 |
| team-ockham | 37 | 0.14 |
| team-terminal | 42 | 2.55 |
