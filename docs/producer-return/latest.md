# Producer return (producer-return-v1)

Generated: 2026-12-23T07:28:47.000Z | GRQ version: 1.2.232 | Window: 28 days | Half-life: 7 days

Coverage: 17193 rows, 2026-11-27T16:56:36.000Z → 2026-12-23T06:03:08.000Z, 25.5 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 9.72 | 0.382088 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-23T05:42:16.000Z | 4096 | 0.07 | 0.992702 |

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
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 11 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 100 |
| Ockham | 1 | 10 | 17 |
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

Follow: eligible: 25.250069444444446 days of ledger coverage, 20 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 25.50747685185185 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 25.471192129629628 days of ledger coverage, 20 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 12 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 13 | 0 | 5716.22 | 0 |

Follow share in the after-window: 1928 of 2067 producer runs (93.3%)

## elephant

Coverage: 1697 rows, 2026-11-27T17:45:00.000Z → 2026-12-22T23:45:06.000Z, 25.3 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 129 | 0 | 0 | 76.42 | 0 | 0 | 0 | 0 | 92 | 0 | 0 | 0 | dry-run 126, unset 3 | 37 | 0 |
| Forests | 339 | 1 | 1 | 296.50 | 117 | 113 | 0 | 0 | 218 | 0.00265181 | 0.0000130837 | 0.0000105396 | dry-run 327, unset 12 | 2 | 4 |
| IntelligentDesign | 110 | 0 | 1 | 255.17 | 62 | 14 | 0 | 0 | 0 | 0.000242288 | 2.92467e-7 | 6.97615e-7 | dry-run 105, unset 5 | 47 | 48 |
| Lamarck | 218 | 0 | 0 | 184.72 | 20 | 19 | 0 | 0 | 196 | 0.000112575 | 7.35303e-7 | 6.57442e-7 | dry-run 207, unset 11 | 2 | 1 |
| Ockham | 96 | 0 | 1 | 77.10 | 14 | 13 | 0 | 0 | 80 | 0.0000361716 | 6.6308e-7 | 5.39755e-7 | dry-run 91, unset 5 | 1 | 1 |
| discovery | 116 | 0 | 0 | 88.48 | 0 | 0 | 0 | 49 | 0 | 0 | 0 | 0 | dry-run 106, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 109 | 99 | 0 | 13.66 |  |
| actualsValidation | 107 | 49 | 0 | 8.37 |  |
| fxDaily | 117 | 0 | 0 | 5.94 |  |
| quality | 110 | 17 | 1 | 99.84 | none 25 |
| snapshot | 121 | 0 | 0 | 29.22 | none 63, skipped 58 |
| validation | 125 | 0 | 2 | 651.02 |  |

## other

Coverage: 3009 rows, 2026-11-27T16:56:36.000Z → 2026-12-23T06:03:08.000Z, 25.5 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 72 | 1 | 0 | 106.55 | 18 | 5 | 0 | 0 | 0 | 0.000013837 | 0 | 9.13698e-8 | unset 72 | 53 | 13 |
| learn | 458 | 0 | 1 | 571.81 | 44 | 0 | 0 | 0 | 404 | 0 | 0 | 0 | unset 458 | 9 | 44 |
| sampler | 643 | 277 | 1 | 1092.09 | 401 | 12 | 0 | 0 | 11 | 4.85724e-9 | 1.28702e-11 | 7.45834e-12 | unset 643 | 41 | 389 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 8 | 2 | 0 | 590.10 |  |
| easy | 777 | 9 | 0 | 1153.53 |  |
| industry | 82 | 8 | 0 | 46.64 |  |
| location | 68 | 13 | 0 | 35.66 |  |
| scorer | 822 | 614 | 2 | 598.99 |  |
| worldUncertaintyIndex | 79 | 0 | 0 | 0.35 |  |

## rocket

Coverage: 4631 rows, 2026-11-27T17:02:08.000Z → 2026-12-23T05:12:54.000Z, 25.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1161 | 0 | 4 | 1685.96 | 33 | 0 | 0 | 0 | 1098 | 0 | 0 | 0 | dry-run 1106, fallback-no-table 1, unset 54 | 25 | 33 |
| sampler | 2952 | 102 | 12 | 3754.13 | 2815 | 71 | 0 | 0 | 35 | 0.00000866161 | 6.2648e-9 | 3.77614e-9 | dry-run 2765, fallback-no-table 2, unset 185 | 87 | 2744 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 518 | 3 | 1 | 606.35 | none 2, samples 499 |

## sloth

Coverage: 7856 rows, 2026-11-27T17:03:58.000Z → 2026-12-23T04:22:29.000Z, 25.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 203 | 0 | 0 | 110.33 | 0 | 0 | 0 | 0 | 167 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 78, unset 10 | 36 | 0 |
| Forests | 1832 | 0 | 4 | 1589.05 | 702 | 667 | 0 | 0 | 1120 | 0.0144754 | 0.0000104066 | 0.00000973336 | dry-run 58, fallback-ineligible 467, follow 1238, unset 69 | 6 | 35 |
| IntelligentDesign | 224 | 0 | 1 | 487.48 | 77 | 33 | 0 | 0 | 0 | 0.0000830298 | 2.14496e-7 | 1.86562e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 88, unset 10 | 146 | 44 |
| Lamarck | 403 | 0 | 0 | 349.95 | 26 | 26 | 0 | 0 | 370 | 0.000229436 | 4.1534e-7 | 5.77562e-7 | dry-run 34, fallback-ineligible 190, follow 150, unset 29 | 7 | 0 |
| Ockham | 353 | 0 | 2 | 295.71 | 109 | 104 | 0 | 0 | 241 | 0.000339008 | 0.00000103204 | 0.00000109768 | dry-run 14, fallback-ineligible 106, follow 218, unset 15 | 1 | 5 |
| discovery | 230 | 0 | 0 | 179.30 | 0 | 0 | 0 | 90 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 90, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 760 | 18 | 4 | 1030.96 | 696 | 5 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 65, unset 70 | 34 | 691 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 277 | 0 | 0 | 54.36 |  |
| exchange | 235 | 0 | 1 | 77.92 |  |
| fx | 244 | 0 | 0 | 83.53 |  |
| industry | 259 | 0 | 0 | 165.68 |  |
| location | 284 | 1 | 1 | 184.21 |  |
| team | 759 | 2 | 3 | 884.03 | none 11, samples 716 |
| team-ID | 238 | 0 | 0 | 167.69 |  |
| team-backprop | 247 | 0 | 0 | 42.33 |  |
| team-discovery | 232 | 0 | 0 | 91.75 | none 123 |
| team-forests | 260 | 0 | 0 | 1.10 |  |
| team-lamarck | 238 | 4 | 1 | 187.07 |  |
| team-ockham | 242 | 0 | 0 | 1.02 |  |
| team-terminal | 256 | 0 | 0 | 15.92 | samples 213 |
