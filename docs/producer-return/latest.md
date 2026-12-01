# Producer return (producer-return-v1)

Generated: 2026-12-01T04:38:02.000Z | GRQ version: 1.2.107 | Window: 28 days | Half-life: 7 days

Coverage: 2192 rows, 2026-11-27T16:56:36.000Z → 2026-12-01T03:37:41.000Z, 3.4 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-01T03:37:41.000Z | 1233 | 0.04 | 0.995859 |

## Pool weights

### elephant

Derived: too little evidence: 3.4 days of coverage (minimum 7)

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

Derived: too little evidence: 3.4 days of coverage (minimum 7)

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

### sloth

Derived: too little evidence: 3.4 days of coverage (minimum 7)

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

Follow: not eligible: 3.4 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 3.4 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 3.4 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 201 rows, 2026-11-27T17:45:00.000Z → 2026-12-01T02:52:08.000Z, 3.4 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 13 | 0 | 0 | 8.92 | 0 | 0 | 0 | 0 | dry-run 10, unset 3 | 6 | 0 |
| Forests | 42 | 0 | 1 | 35.99 | 16 | 0.00014562 | 0.00000404634 | 0.00000406258 | dry-run 30, unset 12 | 2 | 1 |
| IntelligentDesign | 11 | 0 | 0 | 27.23 | 5 | 0.000013155 | 4.83152e-7 | 4.83152e-7 | dry-run 6, unset 5 | 6 | 3 |
| Lamarck | 30 | 0 | 0 | 24.92 | 7 | 0.0000103348 | 4.14733e-7 | 4.14733e-7 | dry-run 19, unset 11 | 2 | 1 |
| Ockham | 7 | 0 | 0 | 5.89 | 3 | 0.0000179837 | 0.00000305498 | 0.00000305498 | dry-run 2, unset 5 | 1 | 0 |
| discovery | 17 | 0 | 0 | 18.73 | 0 | 0 | 0 | 0 | dry-run 7, unset 10 | 17 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 18 | 1.93 |
| actualsValidation | 10 | 0.19 |
| fxDaily | 13 | 0.59 |
| quality | 15 | 24.46 |
| snapshot | 10 | 1.80 |
| validation | 15 | 75.76 |

## other

Coverage: 403 rows, 2026-11-27T16:56:36.000Z → 2026-12-01T03:00:00.000Z, 3.4 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 14 | 0 | 0 | 18.38 | 4 | 0.00000769925 | 4.18962e-7 | 4.18962e-7 | unset 14 | 10 | 1 |
| learn | 52 | 0 | 1 | 73.31 | 4 | 0 | 0 | 0 | unset 52 | 9 | 4 |
| sampler | 91 | 1 | 0 | 186.21 | 72 | 0 | 0 | 0 | unset 91 | 18 | 72 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 99 | 148.55 |
| industry | 12 | 7.43 |
| location | 10 | 6.45 |
| scorer | 111 | 81.07 |
| worldUncertaintyIndex | 14 | 0.05 |

## rocket

Coverage: 599 rows, 2026-11-27T17:02:08.000Z → 2026-12-01T03:37:41.000Z, 3.4 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 131 | 0 | 1 | 195.58 | 5 | 0 | 0 | 0 | dry-run 77, unset 54 | 22 | 5 |
| sampler | 399 | 1 | 5 | 502.46 | 304 | 0 | 0 | 0 | dry-run 213, fallback-no-table 1, unset 185 | 83 | 304 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 69 | 80.22 |

## sloth

Coverage: 989 rows, 2026-11-27T17:03:58.000Z → 2026-12-01T03:34:45.000Z, 3.4 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 30 | 0 | 0 | 19.26 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 5, unset 10 | 8 | 0 |
| Forests | 145 | 0 | 0 | 133.84 | 92 | 0.0011318 | 0.00000845644 | 0.00000845644 | dry-run 58, fallback-ineligible 18, unset 69 | 6 | 4 |
| IntelligentDesign | 26 | 0 | 1 | 57.73 | 11 | 0.0000259143 | 4.48854e-7 | 4.5077e-7 | dry-run 13, fallback-ineligible 3, unset 10 | 14 | 2 |
| Lamarck | 68 | 0 | 0 | 67.40 | 7 | 0.000107874 | 0.0000016004 | 0.0000016004 | dry-run 34, fallback-ineligible 5, unset 29 | 7 | 0 |
| Ockham | 31 | 0 | 0 | 27.93 | 22 | 0.000163447 | 0.00000585296 | 0.00000585296 | dry-run 14, fallback-ineligible 2, unset 15 | 1 | 2 |
| discovery | 31 | 0 | 0 | 34.24 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 4, unset 15 | 31 | 0 |
| discoveryReplay | 31 | 0 | 0 | 3.09 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 7, unset 10 | 31 | 0 |
| sampler | 155 | 0 | 3 | 200.99 | 115 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 18, unset 70 | 32 | 115 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 26 | 5.31 |
| exchange | 35 | 9.44 |
| fx | 30 | 10.62 |
| industry | 28 | 18.34 |
| location | 36 | 23.23 |
| team | 95 | 110.79 |
| team-ID | 31 | 18.78 |
| team-backprop | 22 | 3.77 |
| team-discovery | 44 | 15.28 |
| team-forests | 31 | 0.11 |
| team-lamarck | 31 | 23.71 |
| team-ockham | 33 | 0.12 |
| team-terminal | 30 | 1.58 |
