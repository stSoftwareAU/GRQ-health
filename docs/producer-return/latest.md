# Producer return (producer-return-v1)

Generated: 2026-12-19T12:13:31.000Z | GRQ version: 1.2.198 | Window: 28 days | Half-life: 7 days

Coverage: 14378 rows, 2026-11-27T16:56:36.000Z → 2026-12-19T11:15:04.000Z, 21.8 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 5.91 | 0.556772 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-19T11:15:04.000Z | 2387 | 0.04 | 0.995989 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 9 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 59 |
| Ockham | 1 | 10 | 6 |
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

Derived: derived from decayed return: 2 competing producers share 70 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 35 |
| sampler | 5 | 50 | 35 |

### sloth

Derived: derived from decayed return: 8 competing producers share 160 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| sampler | 5 | 50 | 6 |
| discovery | 1 | 10 | 6 |
| team | 1 | 10 | 10 |
| team-ID | 1 | 10 | 10 |
| team-discovery | 1 | 10 | 10 |
| team-terminal | 1 | 10 | 10 |
| team-lamarck | 1 | 10 | 10 |
| team-backprop | 1 | 10 | 10 |
| team-forests | 1 | 10 | 10 |
| team-ockham | 1 | 10 | 10 |
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 12 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 102 |
| Ockham | 1 | 10 | 14 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 6 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 21.69564814814815 days of ledger coverage, 16 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 21.738530092592594 days of ledger coverage, 16 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 21.757708333333333 days of ledger coverage, 16 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 8 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 9 | 0 | 3973.96 | 0 |

Follow share in the after-window: 1275 of 1413 producer runs (90.2%)

## elephant

Coverage: 1480 rows, 2026-11-27T17:45:00.000Z → 2026-12-19T10:26:44.000Z, 21.7 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 119 | 0 | 0 | 71.15 | 0 | 0 | 0 | 83 | 0 | 0 | 0 | dry-run 116, unset 3 | 36 | 0 |
| Forests | 296 | 1 | 1 | 259.15 | 94 | 0 | 0 | 198 | 0.00247478 | 0.0000170818 | 0.0000110085 | dry-run 284, unset 12 | 2 | 4 |
| IntelligentDesign | 97 | 0 | 0 | 225.39 | 58 | 0 | 0 | 0 | 0.000240849 | 3.95214e-7 | 9.34908e-7 | dry-run 92, unset 5 | 39 | 45 |
| Lamarck | 190 | 0 | 0 | 161.50 | 18 | 0 | 0 | 170 | 0.0000971091 | 7.68709e-7 | 6.33107e-7 | dry-run 179, unset 11 | 2 | 1 |
| Ockham | 83 | 0 | 0 | 66.69 | 9 | 0 | 0 | 73 | 0.000019021 | 6.07672e-8 | 2.47604e-7 | dry-run 78, unset 5 | 1 | 1 |
| discovery | 95 | 0 | 0 | 82.05 | 0 | 0 | 28 | 0 | 0 | 0 | 0 | dry-run 85, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 94 | 94 | 0 | 11.24 |  |
| actualsValidation | 95 | 49 | 0 | 6.50 |  |
| fxDaily | 107 | 0 | 0 | 5.23 |  |
| quality | 98 | 13 | 1 | 84.30 | none 22 |
| snapshot | 102 | 0 | 0 | 24.23 | none 63, skipped 39 |
| validation | 104 | 0 | 1 | 537.91 |  |

## other

Coverage: 2392 rows, 2026-11-27T16:56:36.000Z → 2026-12-19T10:36:55.000Z, 21.7 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 59 | 0 | 0 | 90.79 | 17 | 0 | 0 | 0 | 0.000013837 | 0 | 1.37647e-7 | unset 59 | 42 | 12 |
| learn | 391 | 0 | 1 | 482.26 | 38 | 0 | 0 | 343 | 0 | 0 | 0 | unset 391 | 9 | 38 |
| sampler | 408 | 90 | 1 | 950.32 | 353 | 0 | 0 | 9 | 0 | 0 | 0 | unset 408 | 37 | 353 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 6 | 1 | 0 | 500.61 |  |
| easy | 657 | 9 | 0 | 982.51 |  |
| industry | 67 | 0 | 0 | 42.31 |  |
| location | 52 | 0 | 0 | 33.64 |  |
| scorer | 689 | 585 | 1 | 509.98 |  |
| worldUncertaintyIndex | 63 | 0 | 0 | 0.28 |  |

## rocket

Coverage: 3927 rows, 2026-11-27T17:02:08.000Z → 2026-12-19T10:45:37.000Z, 21.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 960 | 0 | 1 | 1403.06 | 30 | 0 | 0 | 904 | 0 | 0 | 0 | dry-run 905, fallback-no-table 1, unset 54 | 24 | 30 |
| sampler | 2526 | 102 | 7 | 3230.47 | 2399 | 0 | 0 | 30 | 0 | 0 | 0 | dry-run 2339, fallback-no-table 2, unset 185 | 87 | 2399 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 441 | 3 | 1 | 516.08 | none 2, samples 422 |

## sloth

Coverage: 6579 rows, 2026-11-27T17:03:58.000Z → 2026-12-19T11:15:04.000Z, 21.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 173 | 0 | 0 | 93.30 | 0 | 0 | 0 | 142 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 48, unset 10 | 31 | 0 |
| Forests | 1404 | 0 | 0 | 1227.82 | 487 | 0 | 0 | 911 | 0.0128483 | 0.0000142417 | 0.0000114584 | dry-run 58, fallback-ineligible 467, follow 810, unset 69 | 6 | 25 |
| IntelligentDesign | 198 | 0 | 1 | 427.24 | 68 | 0 | 0 | 0 | 0.0000710681 | 2.23185e-7 | 1.76515e-7 | dry-run 13, fallback-ineligible 112, follow 63, unset 10 | 129 | 42 |
| Lamarck | 361 | 0 | 0 | 315.10 | 25 | 0 | 0 | 329 | 0.000225586 | 5.65977e-7 | 6.93416e-7 | dry-run 34, fallback-ineligible 190, follow 108, unset 29 | 7 | 0 |
| Ockham | 281 | 0 | 1 | 234.22 | 75 | 0 | 0 | 204 | 0.000250919 | 7.40347e-7 | 9.99056e-7 | dry-run 14, fallback-ineligible 106, follow 146, unset 15 | 1 | 4 |
| discovery | 202 | 0 | 0 | 172.84 | 0 | 0 | 62 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 62, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 732 | 18 | 4 | 996.10 | 668 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 37, unset 70 | 34 | 668 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 231 | 0 | 0 | 45.92 |  |
| exchange | 201 | 0 | 1 | 62.16 |  |
| fx | 206 | 0 | 0 | 72.54 |  |
| industry | 211 | 0 | 0 | 134.35 |  |
| location | 231 | 1 | 1 | 149.72 |  |
| team | 645 | 2 | 2 | 753.69 | none 8, samples 609 |
| team-ID | 203 | 0 | 0 | 142.38 |  |
| team-backprop | 203 | 0 | 0 | 33.69 |  |
| team-discovery | 205 | 0 | 0 | 80.60 | none 96 |
| team-forests | 211 | 0 | 0 | 0.87 |  |
| team-lamarck | 198 | 4 | 0 | 154.50 |  |
| team-ockham | 188 | 0 | 0 | 0.76 |  |
| team-terminal | 215 | 0 | 0 | 13.56 | samples 179 |
