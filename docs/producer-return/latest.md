# Producer return (producer-return-v1)

Generated: 2026-12-02T18:04:36.000Z | GRQ version: 1.2.114 | Window: 28 days | Half-life: 7 days

Coverage: 3184 rows, 2026-11-27T16:56:36.000Z → 2026-12-02T16:55:00.000Z, 5.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-02T16:55:00.000Z | 1811 | 0.05 | 0.995225 |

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

Derived: too little evidence: 5.0 days of coverage (minimum 7)

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

### sloth

Derived: too little evidence: 4.9 days of coverage (minimum 7)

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

Follow: not eligible: 5.0 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 4.9 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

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
| Forests | 59 | 0 | 1 | 51.22 | 25 | 0.000301324 | 0.00000588262 | 0.00000590554 | dry-run 47, unset 12 | 2 | 1 |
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

Coverage: 586 rows, 2026-11-27T16:56:36.000Z → 2026-12-02T16:55:00.000Z, 5.0 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 23 | 0 | 0 | 33.50 | 8 | 0.00000769925 | 2.29804e-7 | 2.29804e-7 | unset 23 | 15 | 5 |
| learn | 83 | 0 | 1 | 113.03 | 8 | 0 | 0 | 0 | unset 83 | 9 | 8 |
| sampler | 125 | 6 | 0 | 261.81 | 104 | 0 | 0 | 0 | unset 125 | 18 | 104 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 141 | 211.57 |
| industry | 22 | 13.73 |
| location | 16 | 10.34 |
| scorer | 157 | 114.10 |
| worldUncertaintyIndex | 19 | 0.07 |

## rocket

Coverage: 883 rows, 2026-11-27T17:02:08.000Z → 2026-12-02T16:31:58.000Z, 5.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 196 | 0 | 1 | 292.78 | 5 | 0 | 0 | 0 | dry-run 142, unset 54 | 22 | 5 |
| sampler | 590 | 2 | 5 | 743.30 | 488 | 0 | 0 | 0 | dry-run 404, fallback-no-table 1, unset 185 | 83 | 488 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 97 | 113.25 |

## sloth

Coverage: 1419 rows, 2026-11-27T17:03:58.000Z → 2026-12-02T14:50:38.000Z, 4.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 37 | 0 | 0 | 23.35 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 12, unset 10 | 9 | 0 |
| Forests | 213 | 0 | 0 | 193.67 | 126 | 0.0013504 | 0.0000069727 | 0.0000069727 | dry-run 58, fallback-ineligible 86, unset 69 | 6 | 9 |
| IntelligentDesign | 44 | 0 | 1 | 97.84 | 20 | 0.0000396384 | 4.05156e-7 | 4.07285e-7 | dry-run 13, fallback-ineligible 21, unset 10 | 23 | 5 |
| Lamarck | 90 | 0 | 0 | 86.62 | 11 | 0.000147143 | 0.00000169874 | 0.00000169874 | dry-run 34, fallback-ineligible 27, unset 29 | 7 | 0 |
| Ockham | 44 | 0 | 0 | 39.76 | 23 | 0.000163447 | 0.00000411136 | 0.00000411136 | dry-run 14, fallback-ineligible 15, unset 15 | 1 | 3 |
| discovery | 53 | 0 | 0 | 58.35 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 26, unset 15 | 53 | 0 |
| discoveryReplay | 42 | 0 | 0 | 4.17 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 18, unset 10 | 42 | 0 |
| sampler | 230 | 0 | 3 | 299.75 | 184 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 93, unset 70 | 32 | 184 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 44 | 8.83 |
| exchange | 44 | 11.65 |
| fx | 40 | 14.73 |
| industry | 40 | 25.75 |
| location | 44 | 28.42 |
| team | 138 | 161.62 |
| team-ID | 45 | 28.47 |
| team-backprop | 35 | 5.62 |
| team-discovery | 59 | 21.26 |
| team-forests | 45 | 0.17 |
| team-lamarck | 45 | 34.27 |
| team-ockham | 41 | 0.15 |
| team-terminal | 46 | 2.83 |
