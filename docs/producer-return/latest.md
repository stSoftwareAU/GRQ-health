# Producer return (producer-return-v1)

Generated: 2026-12-22T13:01:53.000Z | GRQ version: 1.2.216 | Window: 28 days | Half-life: 7 days

Coverage: 16685 rows, 2026-11-27T16:56:36.000Z → 2026-12-22T11:44:07.000Z, 24.8 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 8.95 | 0.412306 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-22T11:44:07.000Z | 3803 | 0.05 | 0.994667 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 58 |
| Ockham | 1 | 10 | 7 |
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

Derived: unknown return: learn published but no publish has a measured gain

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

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
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 12 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 101 |
| Ockham | 1 | 10 | 16 |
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

Follow: eligible: 24.55178240740741 days of ledger coverage, 19 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 24.779155092592593 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 24.745462962962964 days of ledger coverage, 19 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 11 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 12 | 0 | 5369.86 | 0 |

Follow share in the after-window: 1805 of 1944 producer runs (92.8%)

## elephant

Coverage: 1670 rows, 2026-11-27T17:45:00.000Z → 2026-12-22T06:59:34.000Z, 24.6 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 126 | 0 | 0 | 74.60 | 0 | 0 | 0 | 0 | 89 | 0 | 0 | 0 | dry-run 123, unset 3 | 37 | 0 |
| Forests | 334 | 1 | 1 | 292.12 | 116 | 112 | 0 | 0 | 214 | 0.00264955 | 0.0000135807 | 0.0000106547 | dry-run 322, unset 12 | 2 | 4 |
| IntelligentDesign | 109 | 0 | 1 | 252.47 | 61 | 14 | 0 | 0 | 0 | 0.000242288 | 3.00532e-7 | 7.28123e-7 | dry-run 104, unset 5 | 47 | 47 |
| Lamarck | 215 | 0 | 0 | 182.21 | 20 | 19 | 0 | 0 | 193 | 0.000112575 | 7.62103e-7 | 6.67983e-7 | dry-run 204, unset 11 | 2 | 1 |
| Ockham | 93 | 0 | 0 | 75.01 | 14 | 13 | 0 | 0 | 78 | 0.0000361716 | 7.17735e-7 | 5.58267e-7 | dry-run 88, unset 5 | 1 | 1 |
| discovery | 114 | 0 | 0 | 88.06 | 0 | 0 | 0 | 47 | 0 | 0 | 0 | 0 | dry-run 104, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 107 | 99 | 0 | 13.39 |  |
| actualsValidation | 105 | 49 | 0 | 7.91 |  |
| fxDaily | 116 | 0 | 0 | 5.93 |  |
| quality | 108 | 15 | 1 | 93.75 | none 25 |
| snapshot | 120 | 0 | 0 | 28.86 | none 63, skipped 57 |
| validation | 123 | 0 | 2 | 636.80 |  |

## other

Coverage: 2915 rows, 2026-11-27T16:56:36.000Z → 2026-12-22T10:48:52.000Z, 24.7 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 71 | 1 | 0 | 105.34 | 17 | 5 | 0 | 0 | 0 | 0.000013837 | 0 | 9.65557e-8 | unset 71 | 53 | 12 |
| learn | 447 | 0 | 1 | 554.45 | 43 | 0 | 0 | 0 | 394 | 0 | 0 | 0 | unset 447 | 9 | 43 |
| sampler | 624 | 276 | 1 | 1045.70 | 386 | 0 | 0 | 0 | 11 | 0 | 0 | 0 | unset 624 | 37 | 386 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 8 | 2 | 0 | 590.10 |  |
| easy | 753 | 9 | 0 | 1119.51 |  |
| industry | 79 | 8 | 0 | 44.86 |  |
| location | 66 | 13 | 0 | 34.36 |  |
| scorer | 791 | 605 | 2 | 574.81 |  |
| worldUncertaintyIndex | 76 | 0 | 0 | 0.33 |  |

## rocket

Coverage: 4486 rows, 2026-11-27T17:02:08.000Z → 2026-12-22T11:44:07.000Z, 24.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1121 | 0 | 3 | 1631.49 | 32 | 0 | 0 | 0 | 1061 | 0 | 0 | 0 | dry-run 1066, fallback-no-table 1, unset 54 | 24 | 32 |
| sampler | 2868 | 102 | 12 | 3651.56 | 2732 | 3 | 0 | 0 | 34 | 0 | 0 | 0 | dry-run 2681, fallback-no-table 2, unset 185 | 87 | 2729 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 497 | 3 | 1 | 581.61 | none 2, samples 478 |

## sloth

Coverage: 7614 rows, 2026-11-27T17:03:58.000Z → 2026-12-22T10:57:26.000Z, 24.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 199 | 0 | 0 | 108.13 | 0 | 0 | 0 | 0 | 164 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 74, unset 10 | 35 | 0 |
| Forests | 1756 | 0 | 4 | 1525.02 | 665 | 632 | 0 | 0 | 1081 | 0.0143113 | 0.0000109952 | 0.0000100964 | dry-run 58, fallback-ineligible 467, follow 1162, unset 69 | 6 | 33 |
| IntelligentDesign | 217 | 0 | 1 | 472.66 | 72 | 28 | 0 | 0 | 0 | 0.0000742467 | 1.78558e-7 | 1.6428e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 81, unset 10 | 144 | 44 |
| Lamarck | 395 | 0 | 0 | 343.22 | 26 | 26 | 0 | 0 | 362 | 0.000229436 | 4.43653e-7 | 6.03556e-7 | dry-run 34, fallback-ineligible 190, follow 142, unset 29 | 7 | 0 |
| Ockham | 334 | 0 | 2 | 279.31 | 96 | 92 | 0 | 0 | 235 | 0.000319207 | 0.00000100986 | 0.0000010917 | dry-run 14, fallback-ineligible 106, follow 199, unset 15 | 1 | 4 |
| discovery | 225 | 0 | 0 | 178.27 | 0 | 0 | 0 | 85 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 85, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 756 | 18 | 4 | 1025.73 | 692 | 1 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 61, unset 70 | 34 | 691 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 268 | 0 | 0 | 52.61 |  |
| exchange | 229 | 0 | 1 | 75.55 |  |
| fx | 236 | 0 | 0 | 80.96 |  |
| industry | 251 | 0 | 0 | 160.21 |  |
| location | 272 | 1 | 1 | 176.37 |  |
| team | 731 | 2 | 2 | 851.54 | none 10, samples 690 |
| team-ID | 232 | 0 | 0 | 163.34 |  |
| team-backprop | 237 | 0 | 0 | 40.55 |  |
| team-discovery | 230 | 0 | 0 | 90.97 | none 121 |
| team-forests | 252 | 0 | 0 | 1.06 |  |
| team-lamarck | 232 | 4 | 1 | 182.15 |  |
| team-ockham | 233 | 0 | 0 | 0.98 |  |
| team-terminal | 249 | 0 | 0 | 15.65 | samples 209 |
