# Producer return (producer-return-v1)

Generated: 2026-12-24T02:04:21.000Z | GRQ version: 1.2.243 | Window: 28 days | Half-life: 7 days

Coverage: 17720 rows, 2026-11-27T16:56:36.000Z → 2026-12-24T01:07:23.000Z, 26.3 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 10.49 | 0.353874 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-24T01:07:23.000Z | 4421 | 0.04 | 0.99609 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 7 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 56 |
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
| Lamarck | 2 | 20 | 12 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 99 |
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

Follow: eligible: 26.29659722222222 days of ledger coverage, 21 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 26.314467592592592 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 26.33570601851852 days of ledger coverage, 21 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 13 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6102.23 | 0 |

Follow share in the after-window: 2057 of 2196 producer runs (93.7%)

## elephant

Coverage: 1751 rows, 2026-11-27T17:45:00.000Z → 2026-12-24T00:52:06.000Z, 26.3 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 134 | 0 | 0 | 80.28 | 0 | 0 | 0 | 0 | 94 | 0 | 0 | 0 | dry-run 131, unset 3 | 40 | 0 |
| Forests | 351 | 1 | 1 | 307.00 | 118 | 113 | 0 | 0 | 229 | 0.00265181 | 0.0000119915 | 0.000010076 | dry-run 339, unset 12 | 2 | 5 |
| IntelligentDesign | 115 | 0 | 1 | 267.76 | 62 | 14 | 0 | 0 | 0 | 0.000242288 | 2.59932e-7 | 6.27002e-7 | dry-run 110, unset 5 | 52 | 48 |
| Lamarck | 222 | 0 | 0 | 188.42 | 20 | 19 | 0 | 0 | 200 | 0.000112575 | 6.99001e-7 | 6.40042e-7 | dry-run 211, unset 11 | 2 | 1 |
| Ockham | 100 | 0 | 1 | 80.65 | 15 | 14 | 0 | 0 | 83 | 0.0000361822 | 5.87547e-7 | 5.0626e-7 | dry-run 95, unset 5 | 1 | 1 |
| discovery | 120 | 0 | 0 | 95.76 | 3 | 2 | 1 | 49 | 0 | 0.0000141068 | 7.68833e-7 | 4.366e-7 | dry-run 110, unset 10 | 67 | 1 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 114 | 99 | 0 | 14.72 |  |
| actualsValidation | 108 | 49 | 0 | 8.44 |  |
| fxDaily | 121 | 0 | 0 | 6.43 |  |
| quality | 114 | 18 | 1 | 104.89 | none 26 |
| snapshot | 124 | 0 | 0 | 32.01 | none 63, samples 2, skipped 59 |
| validation | 128 | 0 | 2 | 673.59 |  |

## other

Coverage: 3088 rows, 2026-11-27T16:56:36.000Z → 2026-12-23T23:19:52.000Z, 26.3 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 72 | 1 | 0 | 106.55 | 18 | 5 | 0 | 0 | 0 | 0.000013837 | 0 | 8.78385e-8 | unset 72 | 53 | 13 |
| learn | 467 | 0 | 1 | 588.72 | 44 | 0 | 0 | 0 | 413 | 0 | 0 | 0 | unset 467 | 9 | 44 |
| sampler | 668 | 277 | 1 | 1134.16 | 425 | 36 | 0 | 0 | 11 | 1.25964e-8 | 3.00291e-11 | 1.87381e-11 | unset 668 | 42 | 389 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 8 | 2 | 0 | 590.10 |  |
| easy | 801 | 9 | 0 | 1187.63 |  |
| industry | 82 | 8 | 0 | 46.64 |  |
| location | 68 | 13 | 0 | 35.66 |  |
| scorer | 841 | 614 | 2 | 615.99 |  |
| worldUncertaintyIndex | 81 | 0 | 0 | 0.37 |  |

## rocket

Coverage: 4775 rows, 2026-11-27T17:02:08.000Z → 2026-12-24T00:34:58.000Z, 26.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1196 | 0 | 4 | 1736.52 | 33 | 0 | 0 | 0 | 1133 | 0 | 0 | 0 | dry-run 1141, fallback-no-table 1, unset 54 | 25 | 33 |
| sampler | 3047 | 102 | 13 | 3868.72 | 2909 | 161 | 0 | 0 | 35 | 0.0000201586 | 1.34644e-8 | 8.62269e-9 | dry-run 2860, fallback-no-table 2, unset 185 | 87 | 2748 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 532 | 3 | 1 | 622.79 | none 2, samples 513 |

## sloth

Coverage: 8106 rows, 2026-11-27T17:03:58.000Z → 2026-12-24T01:07:23.000Z, 26.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 207 | 0 | 0 | 112.60 | 0 | 0 | 0 | 0 | 171 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 82, unset 10 | 36 | 0 |
| Forests | 1918 | 0 | 5 | 1657.79 | 704 | 669 | 0 | 0 | 1203 | 0.0145136 | 0.00000971971 | 0.00000925764 | dry-run 58, fallback-ineligible 467, follow 1324, unset 69 | 6 | 35 |
| IntelligentDesign | 235 | 0 | 1 | 510.37 | 79 | 34 | 0 | 0 | 0 | 0.0000907564 | 2.29049e-7 | 1.99077e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 99, unset 10 | 155 | 45 |
| Lamarck | 413 | 0 | 0 | 358.40 | 27 | 27 | 0 | 0 | 379 | 0.000231822 | 4.05465e-7 | 5.58574e-7 | dry-run 34, fallback-ineligible 190, follow 160, unset 29 | 7 | 0 |
| Ockham | 364 | 0 | 2 | 304.91 | 113 | 108 | 0 | 0 | 248 | 0.000339076 | 9.71283e-7 | 0.00000104631 | dry-run 14, fallback-ineligible 106, follow 229, unset 15 | 1 | 5 |
| discovery | 231 | 0 | 0 | 180.56 | 1 | 1 | 0 | 90 | 0 | 3.40117e-7 | 1.96739e-8 | 7.09395e-9 | dry-run 12, fallback-ineligible 113, follow 91, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 766 | 18 | 4 | 1038.59 | 702 | 11 | 0 | 0 | 25 | 0.00000540676 | 6.89349e-8 | 1.28984e-8 | dry-run 67, fallback-ineligible 558, follow 71, unset 70 | 34 | 691 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 291 | 0 | 1 | 57.03 |  |
| exchange | 245 | 0 | 1 | 82.38 |  |
| fx | 251 | 0 | 0 | 85.41 |  |
| industry | 266 | 0 | 0 | 170.02 |  |
| location | 292 | 1 | 1 | 189.37 |  |
| team | 781 | 2 | 3 | 911.62 | none 12, samples 737 |
| team-ID | 244 | 0 | 0 | 172.14 |  |
| team-backprop | 252 | 0 | 0 | 43.52 |  |
| team-discovery | 243 | 0 | 0 | 96.36 | none 134 |
| team-forests | 270 | 0 | 0 | 1.14 |  |
| team-lamarck | 241 | 4 | 1 | 189.48 |  |
| team-ockham | 255 | 0 | 0 | 1.08 |  |
| team-terminal | 261 | 0 | 0 | 16.21 | samples 218 |
