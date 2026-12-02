# Producer return (producer-return-v1)

Generated: 2026-12-02T11:56:23.000Z | GRQ version: 1.2.113 | Window: 28 days | Half-life: 7 days

Coverage: 3053 rows, 2026-11-27T16:56:36.000Z → 2026-12-02T11:20:04.000Z, 4.8 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-02T10:31:22.000Z | 1730 | 0.06 | 0.994171 |

## Pool weights

### elephant

Derived: too little evidence: 4.6 days of coverage (minimum 7)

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

Derived: too little evidence: 4.7 days of coverage (minimum 7)

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

### sloth

Derived: too little evidence: 4.8 days of coverage (minimum 7)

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

Follow: not eligible: 4.6 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 4.7 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 4.8 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 296 rows, 2026-11-27T17:45:00.000Z → 2026-12-02T07:28:08.000Z, 4.6 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 18 | 0 | 0 | 11.44 | 0 | 0 | 0 | 0 | dry-run 15, unset 3 | 7 | 0 |
| Forests | 59 | 0 | 1 | 51.22 | 25 | 0.000301324 | 0.00000588262 | 0.00000590452 | dry-run 47, unset 12 | 2 | 1 |
| IntelligentDesign | 17 | 0 | 0 | 38.79 | 10 | 0.0000160237 | 4.13052e-7 | 4.13052e-7 | dry-run 12, unset 5 | 7 | 6 |
| Lamarck | 40 | 0 | 0 | 33.58 | 10 | 0.0000226018 | 6.73018e-7 | 6.73018e-7 | dry-run 29, unset 11 | 2 | 1 |
| Ockham | 14 | 0 | 0 | 11.94 | 3 | 0.0000179837 | 0.00000150655 | 0.00000150655 | dry-run 9, unset 5 | 1 | 0 |
| discovery | 23 | 0 | 0 | 25.69 | 0 | 0 | 0 | 0 | dry-run 13, unset 10 | 23 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 27 | 2.48 |
| actualsValidation | 18 | 0.42 |
| fxDaily | 19 | 1.04 |
| quality | 23 | 27.43 |
| snapshot | 15 | 3.50 |
| validation | 23 | 114.73 |

## other

Coverage: 569 rows, 2026-11-27T16:56:36.000Z → 2026-12-02T10:31:22.000Z, 4.7 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 23 | 0 | 0 | 33.50 | 8 | 0.00000769925 | 2.29804e-7 | 2.29804e-7 | unset 23 | 15 | 5 |
| learn | 77 | 0 | 1 | 105.25 | 7 | 0 | 0 | 0 | unset 77 | 9 | 7 |
| sampler | 123 | 6 | 0 | 248.61 | 102 | 0 | 0 | 0 | unset 123 | 18 | 102 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 141 | 211.57 |
| industry | 22 | 13.73 |
| location | 16 | 10.34 |
| scorer | 148 | 105.69 |
| worldUncertaintyIndex | 19 | 0.07 |

## rocket

Coverage: 845 rows, 2026-11-27T17:02:08.000Z → 2026-12-02T09:14:06.000Z, 4.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 183 | 0 | 1 | 273.43 | 5 | 0 | 0 | 0 | dry-run 129, unset 54 | 22 | 5 |
| sampler | 572 | 2 | 5 | 720.54 | 471 | 0 | 0 | 0 | dry-run 386, fallback-no-table 1, unset 185 | 83 | 471 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 90 | 105.03 |

## sloth

Coverage: 1343 rows, 2026-11-27T17:03:58.000Z → 2026-12-02T11:20:04.000Z, 4.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 36 | 0 | 0 | 22.73 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 11, unset 10 | 9 | 0 |
| Forests | 201 | 0 | 0 | 183.08 | 119 | 0.00128312 | 0.00000700863 | 0.00000700863 | dry-run 58, fallback-ineligible 74, unset 69 | 6 | 8 |
| IntelligentDesign | 41 | 0 | 1 | 90.30 | 18 | 0.0000362674 | 4.01643e-7 | 4.03739e-7 | dry-run 13, fallback-ineligible 18, unset 10 | 22 | 4 |
| Lamarck | 87 | 0 | 0 | 83.99 | 10 | 0.000128869 | 0.00000153429 | 0.00000153429 | dry-run 34, fallback-ineligible 24, unset 29 | 7 | 0 |
| Ockham | 42 | 0 | 0 | 37.95 | 23 | 0.000163447 | 0.00000430735 | 0.00000430735 | dry-run 14, fallback-ineligible 13, unset 15 | 1 | 3 |
| discovery | 48 | 0 | 0 | 52.85 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 21, unset 15 | 48 | 0 |
| discoveryReplay | 40 | 0 | 0 | 3.92 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 16, unset 10 | 40 | 0 |
| sampler | 209 | 0 | 3 | 272.01 | 166 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 72, unset 70 | 32 | 166 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 42 | 8.38 |
| exchange | 42 | 11.05 |
| fx | 40 | 14.73 |
| industry | 38 | 24.57 |
| location | 42 | 27.15 |
| team | 133 | 155.63 |
| team-ID | 45 | 28.47 |
| team-backprop | 33 | 5.16 |
| team-discovery | 55 | 19.31 |
| team-forests | 43 | 0.16 |
| team-lamarck | 45 | 34.27 |
| team-ockham | 38 | 0.14 |
| team-terminal | 43 | 2.71 |
