# Producer return (producer-return-v1)

Generated: 2026-12-04T08:15:19.000Z | GRQ version: 1.2.121 | Window: 28 days | Half-life: 7 days

Coverage: 4233 rows, 2026-11-27T16:56:36.000Z → 2026-12-04T06:45:06.000Z, 6.6 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-04T05:29:32.000Z | 2411 | 0.12 | 0.988665 |

## Pool weights

### elephant

Derived: too little evidence: 6.4 days of coverage (minimum 7)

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

Derived: too little evidence: 6.5 days of coverage (minimum 7)

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

### sloth

Derived: too little evidence: 6.5 days of coverage (minimum 7)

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

Follow: not eligible: 6.4 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 6.5 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 6.5 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 409 rows, 2026-11-27T17:45:00.000Z → 2026-12-04T02:56:45.000Z, 6.4 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 30 | 0 | 0 | 17.53 | 0 | 0 | 0 | 0 | dry-run 27, unset 3 | 7 | 0 |
| Forests | 78 | 0 | 1 | 67.60 | 37 | 0.000555563 | 0.00000821839 | 0.00000824829 | dry-run 66, unset 12 | 2 | 2 |
| IntelligentDesign | 22 | 0 | 0 | 51.39 | 14 | 0.0000160237 | 3.11775e-7 | 3.11775e-7 | dry-run 17, unset 5 | 8 | 10 |
| Lamarck | 59 | 0 | 0 | 49.92 | 10 | 0.0000226018 | 4.52784e-7 | 4.52784e-7 | dry-run 48, unset 11 | 2 | 1 |
| Ockham | 21 | 0 | 0 | 17.84 | 3 | 0.0000179837 | 0.00000100829 | 0.00000100829 | dry-run 16, unset 5 | 1 | 0 |
| discovery | 32 | 0 | 0 | 36.12 | 0 | 0 | 0 | 0 | dry-run 22, unset 10 | 32 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 34 | 3.05 |
| actualsValidation | 25 | 0.54 |
| fxDaily | 23 | 1.32 |
| quality | 31 | 30.15 |
| snapshot | 22 | 5.28 |
| validation | 32 | 161.97 |

## other

Coverage: 782 rows, 2026-11-27T16:56:36.000Z → 2026-12-04T06:45:06.000Z, 6.6 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 33 | 0 | 0 | 48.86 | 12 | 0.000013837 | 2.83205e-7 | 2.83205e-7 | unset 33 | 21 | 7 |
| learn | 110 | 0 | 1 | 146.19 | 14 | 0 | 0 | 0 | unset 110 | 9 | 14 |
| sampler | 167 | 26 | 0 | 339.89 | 142 | 0 | 0 | 0 | unset 167 | 20 | 142 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 195 | 292.59 |
| industry | 31 | 19.27 |
| location | 21 | 13.58 |
| scorer | 196 | 147.43 |
| worldUncertaintyIndex | 29 | 0.11 |

## rocket

Coverage: 1180 rows, 2026-11-27T17:02:08.000Z → 2026-12-04T04:55:29.000Z, 6.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 266 | 0 | 1 | 396.99 | 12 | 0 | 0 | 0 | dry-run 212, unset 54 | 23 | 12 |
| sampler | 782 | 4 | 5 | 983.38 | 678 | 0 | 0 | 0 | dry-run 596, fallback-no-table 1, unset 185 | 83 | 678 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 132 | 154.53 |

## sloth

Coverage: 1862 rows, 2026-11-27T17:03:58.000Z → 2026-12-04T05:29:32.000Z, 6.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 47 | 0 | 0 | 27.95 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 22, unset 10 | 9 | 0 |
| Forests | 272 | 0 | 0 | 248.41 | 169 | 0.00254679 | 0.0000102526 | 0.0000102526 | dry-run 58, fallback-ineligible 145, unset 69 | 6 | 11 |
| IntelligentDesign | 55 | 0 | 1 | 122.86 | 25 | 0.0000459409 | 3.73936e-7 | 3.76189e-7 | dry-run 13, fallback-ineligible 32, unset 10 | 29 | 7 |
| Lamarck | 126 | 0 | 0 | 118.35 | 12 | 0.000148443 | 0.00000125424 | 0.00000125424 | dry-run 34, fallback-ineligible 63, unset 29 | 7 | 0 |
| Ockham | 57 | 0 | 0 | 51.33 | 23 | 0.000163447 | 0.00000318449 | 0.00000318449 | dry-run 14, fallback-ineligible 28, unset 15 | 1 | 3 |
| discovery | 71 | 0 | 0 | 77.99 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 44, unset 15 | 71 | 0 |
| discoveryReplay | 62 | 0 | 0 | 6.40 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 38, unset 10 | 62 | 0 |
| sampler | 298 | 0 | 3 | 389.35 | 250 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 161, unset 70 | 32 | 250 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 55 | 10.98 |
| exchange | 64 | 16.69 |
| fx | 54 | 19.88 |
| industry | 52 | 33.57 |
| location | 61 | 39.50 |
| team | 189 | 222.68 |
| team-ID | 55 | 35.41 |
| team-backprop | 46 | 7.51 |
| team-discovery | 69 | 25.47 |
| team-forests | 54 | 0.21 |
| team-lamarck | 61 | 46.96 |
| team-ockham | 54 | 0.21 |
| team-terminal | 60 | 3.88 |
