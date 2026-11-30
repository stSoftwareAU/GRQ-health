# Producer return (producer-return-v1)

Generated: 2026-11-30T15:47:14.000Z | GRQ version: 1.2.106 | Window: 28 days | Half-life: 7 days

Coverage: 1816 rows, 2026-11-27T16:56:36.000Z → 2026-11-30T14:34:42.000Z, 2.9 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-11-30T14:34:42.000Z | 1034 | 0.05 | 0.995025 |

## Pool weights

### elephant

Derived: too little evidence: 2.8 days of coverage (minimum 7)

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

Derived: too little evidence: 2.9 days of coverage (minimum 7)

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

### sloth

Derived: too little evidence: 2.8 days of coverage (minimum 7)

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

Follow: not eligible: 2.8 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 2.9 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 2.8 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 164 rows, 2026-11-27T17:45:00.000Z → 2026-11-30T13:02:19.000Z, 2.8 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 8 | 0 | 0 | 6.27 | 0 | 0 | 0 | 0 | dry-run 5, unset 3 | 6 | 0 |
| Forests | 35 | 0 | 1 | 29.79 | 13 | 0.000102391 | 0.00000343746 | 0.00000345167 | dry-run 23, unset 12 | 2 | 1 |
| IntelligentDesign | 9 | 0 | 0 | 23.23 | 4 | 0.00000655092 | 2.82057e-7 | 2.82057e-7 | dry-run 4, unset 5 | 5 | 3 |
| Lamarck | 21 | 0 | 0 | 17.35 | 3 | 0.00000316409 | 1.82377e-7 | 1.82377e-7 | dry-run 10, unset 11 | 2 | 1 |
| Ockham | 7 | 0 | 0 | 5.89 | 3 | 0.0000179837 | 0.00000305498 | 0.00000305498 | dry-run 2, unset 5 | 1 | 0 |
| discovery | 15 | 0 | 0 | 16.59 | 0 | 0 | 0 | 0 | dry-run 5, unset 10 | 15 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 16 | 1.88 |
| actualsValidation | 9 | 0.15 |
| fxDaily | 12 | 0.58 |
| quality | 11 | 24.39 |
| snapshot | 8 | 1.29 |
| validation | 13 | 66.01 |

## other

Coverage: 333 rows, 2026-11-27T16:56:36.000Z → 2026-11-30T13:12:21.000Z, 2.8 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 11 | 0 | 0 | 13.39 | 2 | 0.00000245384 | 1.83236e-7 | 1.83236e-7 | unset 11 | 9 | 1 |
| learn | 46 | 0 | 1 | 64.32 | 3 | 0 | 0 | 0 | unset 46 | 9 | 3 |
| sampler | 76 | 1 | 0 | 150.81 | 57 | 0 | 0 | 0 | unset 76 | 18 | 57 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 81 | 121.54 |
| industry | 11 | 6.76 |
| location | 9 | 5.78 |
| scorer | 87 | 64.12 |
| worldUncertaintyIndex | 12 | 0.05 |

## rocket

Coverage: 512 rows, 2026-11-27T17:02:08.000Z → 2026-11-30T14:34:42.000Z, 2.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 115 | 0 | 1 | 172.35 | 5 | 0 | 0 | 0 | dry-run 61, unset 54 | 22 | 5 |
| sampler | 342 | 1 | 5 | 431.67 | 248 | 0 | 0 | 0 | dry-run 156, fallback-no-table 1, unset 185 | 83 | 248 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 55 | 63.86 |

## sloth

Coverage: 807 rows, 2026-11-27T17:03:58.000Z → 2026-11-30T11:19:49.000Z, 2.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 23 | 0 | 0 | 15.86 | 0 | 0 | 0 | 0 | dry-run 13, unset 10 | 8 | 0 |
| Forests | 116 | 0 | 0 | 108.18 | 75 | 0.000963088 | 0.00000890251 | 0.00000890251 | dry-run 47, unset 69 | 6 | 4 |
| IntelligentDesign | 20 | 0 | 1 | 43.61 | 9 | 0.000019551 | 4.48266e-7 | 4.49731e-7 | dry-run 10, unset 10 | 10 | 2 |
| Lamarck | 60 | 0 | 0 | 59.89 | 7 | 0.000107874 | 0.00000180112 | 0.00000180112 | dry-run 31, unset 29 | 7 | 0 |
| Ockham | 28 | 0 | 0 | 25.24 | 20 | 0.000159266 | 0.00000631012 | 0.00000631012 | dry-run 13, unset 15 | 1 | 2 |
| discovery | 27 | 0 | 0 | 29.95 | 0 | 0 | 0 | 0 | dry-run 12, unset 15 | 27 | 0 |
| discoveryReplay | 23 | 0 | 0 | 2.55 | 0 | 0 | 0 | 0 | dry-run 13, unset 10 | 23 | 0 |
| sampler | 129 | 0 | 3 | 167.10 | 89 | 0 | 0 | 0 | dry-run 59, unset 70 | 32 | 89 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 22 | 4.51 |
| exchange | 28 | 7.57 |
| fx | 26 | 9.43 |
| industry | 24 | 15.74 |
| location | 31 | 20.03 |
| team | 74 | 86.25 |
| team-ID | 20 | 12.04 |
| team-backprop | 18 | 3.31 |
| team-discovery | 41 | 13.89 |
| team-forests | 25 | 0.09 |
| team-lamarck | 22 | 16.32 |
| team-ockham | 25 | 0.09 |
| team-terminal | 25 | 1.47 |
