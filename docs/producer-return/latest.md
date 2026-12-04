# Producer return (producer-return-v1)

Generated: 2026-12-04T15:01:03.000Z | GRQ version: 1.2.122 | Window: 28 days | Half-life: 7 days

Coverage: 4467 rows, 2026-11-27T16:56:36.000Z → 2026-12-04T13:36:22.000Z, 6.9 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-04T13:36:22.000Z | 2551 | 0.06 | 0.994194 |

## Pool weights

### elephant

Derived: too little evidence: 6.7 days of coverage (minimum 7)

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

Derived: too little evidence: 6.8 days of coverage (minimum 7)

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

### sloth

Derived: too little evidence: 6.9 days of coverage (minimum 7)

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

Follow: not eligible: 6.7 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 6.8 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 6.9 days of ledger coverage (minimum 14); 0 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 447 rows, 2026-11-27T17:45:00.000Z → 2026-12-04T10:47:38.000Z, 6.7 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 34 | 0 | 0 | 19.63 | 0 | 0 | 0 | 0 | dry-run 31, unset 3 | 7 | 0 |
| Forests | 84 | 0 | 1 | 73.52 | 39 | 0.000746 | 0.0000101469 | 0.0000101822 | dry-run 72, unset 12 | 2 | 2 |
| IntelligentDesign | 25 | 0 | 0 | 58.38 | 14 | 0.0000160237 | 2.74484e-7 | 2.74484e-7 | dry-run 20, unset 5 | 11 | 10 |
| Lamarck | 64 | 0 | 0 | 54.11 | 10 | 0.0000226018 | 4.17669e-7 | 4.17669e-7 | dry-run 53, unset 11 | 2 | 1 |
| Ockham | 22 | 0 | 0 | 18.62 | 3 | 0.0000179837 | 9.66012e-7 | 9.66012e-7 | dry-run 17, unset 5 | 1 | 0 |
| discovery | 33 | 0 | 0 | 37.33 | 0 | 0 | 0 | 0 | dry-run 23, unset 10 | 33 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 38 | 4.06 |
| actualsValidation | 29 | 0.61 |
| fxDaily | 24 | 1.33 |
| quality | 34 | 30.19 |
| snapshot | 27 | 6.44 |
| validation | 33 | 169.33 |

## other

Coverage: 818 rows, 2026-11-27T16:56:36.000Z → 2026-12-04T13:36:22.000Z, 6.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 33 | 0 | 0 | 48.86 | 12 | 0.000013837 | 2.83205e-7 | 2.83205e-7 | unset 33 | 21 | 7 |
| learn | 116 | 0 | 1 | 155.15 | 15 | 0 | 0 | 0 | unset 116 | 9 | 15 |
| sampler | 176 | 35 | 0 | 346.80 | 151 | 0 | 0 | 0 | unset 176 | 20 | 151 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 201 | 301.59 |
| industry | 32 | 19.99 |
| location | 21 | 13.58 |
| scorer | 209 | 155.35 |
| worldUncertaintyIndex | 30 | 0.11 |

## rocket

Coverage: 1248 rows, 2026-11-27T17:02:08.000Z → 2026-12-04T13:16:33.000Z, 6.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 288 | 0 | 1 | 429.77 | 14 | 0 | 0 | 0 | dry-run 234, unset 54 | 24 | 14 |
| sampler | 821 | 12 | 6 | 1028.71 | 714 | 0 | 0 | 0 | dry-run 635, fallback-no-table 1, unset 185 | 83 | 714 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 139 | 162.82 |

## sloth

Coverage: 1954 rows, 2026-11-27T17:03:58.000Z → 2026-12-04T13:33:36.000Z, 6.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 55 | 0 | 0 | 31.87 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 30, unset 10 | 12 | 0 |
| Forests | 280 | 0 | 0 | 256.96 | 173 | 0.0029413 | 0.0000114463 | 0.0000114463 | dry-run 58, fallback-ineligible 153, unset 69 | 6 | 11 |
| IntelligentDesign | 58 | 0 | 1 | 129.81 | 25 | 0.0000459409 | 3.53907e-7 | 3.56049e-7 | dry-run 13, fallback-ineligible 35, unset 10 | 32 | 7 |
| Lamarck | 131 | 0 | 0 | 122.62 | 12 | 0.000148443 | 0.00000121061 | 0.00000121061 | dry-run 34, fallback-ineligible 68, unset 29 | 7 | 0 |
| Ockham | 60 | 0 | 1 | 53.71 | 23 | 0.000163447 | 0.00000304303 | 0.00000304378 | dry-run 14, fallback-ineligible 31, unset 15 | 1 | 3 |
| discovery | 75 | 0 | 0 | 82.24 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 48, unset 15 | 75 | 0 |
| discoveryReplay | 64 | 0 | 0 | 6.59 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 40, unset 10 | 64 | 0 |
| sampler | 318 | 0 | 3 | 415.24 | 268 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 181, unset 70 | 32 | 268 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 57 | 11.39 |
| exchange | 68 | 17.72 |
| fx | 55 | 20.22 |
| industry | 54 | 34.88 |
| location | 63 | 40.80 |
| team | 198 | 233.29 |
| team-ID | 57 | 36.91 |
| team-backprop | 50 | 8.26 |
| team-discovery | 72 | 26.87 |
| team-forests | 56 | 0.22 |
| team-lamarck | 63 | 48.59 |
| team-ockham | 56 | 0.22 |
| team-terminal | 64 | 4.06 |
