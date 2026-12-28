# Producer return (producer-return-v1)

Generated: 2026-12-28T08:00:27.000Z | GRQ version: 1.2.296 | Window: 28 days | Half-life: 7 days

Coverage: 19340 rows, 2026-11-30T08:01:17.000Z → 2026-12-28T06:25:16.000Z, 27.9 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-30T08:04:14.000Z | 2026-12-13T14:17:31.000Z | 5028 | 14.74 | 0.232379 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 3.27 | 0.723609 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 2.47 | 0.782726 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-28T06:25:16.000Z | 1108 | 0.07 | 0.993476 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 6 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 49 |
| Ockham | 1 | 10 | 15 |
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
| sampler | 5 | 50 | 7 |
| discovery | 1 | 10 | 9 |
| team | 1 | 10 | 10 |
| team-ID | 1 | 10 | 10 |
| team-discovery | 1 | 10 | 10 |
| team-terminal | 1 | 10 | 10 |
| team-lamarck | 1 | 10 | 10 |
| team-backprop | 1 | 10 | 10 |
| team-forests | 1 | 10 | 10 |
| team-ockham | 1 | 10 | 10 |
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 10 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 63 |
| Ockham | 1 | 10 | 12 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 46 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.82962962962963 days of ledger coverage, 25 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.889722222222222 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.928657407407407 days of ledger coverage, 25 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1829 rows, 2026-11-30T08:01:17.000Z → 2026-12-28T03:55:57.000Z, 27.8 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 147 | 0 | 0 | 90.06 | 0 | 0 | 0 | 0 | 98 | 0 | 0 | 0 | dry-run 147 | 49 | 0 |
| Forests | 358 | 11 | 0 | 312.60 | 130 | 124 | 0 | 0 | 217 | 0.00364841 | 0.0000408128 | 0.000015202 | dry-run 358 | 0 | 6 |
| IntelligentDesign | 125 | 0 | 1 | 286.76 | 70 | 17 | 0 | 0 | 0 | 0.000285141 | 0.00000529987 | 7.99292e-7 | dry-run 125 | 54 | 53 |
| Lamarck | 233 | 0 | 0 | 198.57 | 22 | 22 | 0 | 0 | 211 | 0.000180668 | 0.00000427017 | 0.00000120719 | dry-run 233 | 0 | 0 |
| Ockham | 110 | 0 | 1 | 90.18 | 26 | 25 | 0 | 0 | 83 | 0.000177387 | 0.0000168074 | 0.00000368241 | dry-run 110 | 0 | 1 |
| discovery | 124 | 0 | 0 | 106.39 | 12 | 10 | 3 | 52 | 0 | 0.000024955 | 4.48366e-7 | 4.379e-7 | dry-run 124 | 57 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 114 | 84 | 0 | 16.35 |  |
| actualsValidation | 112 | 43 | 0 | 8.76 |  |
| fxDaily | 127 | 0 | 0 | 6.86 |  |
| quality | 117 | 21 | 0 | 105.26 | none 28 |
| snapshot | 132 | 0 | 0 | 43.58 | no-candidate 2, none 67, samples 4, skipped 59 |
| validation | 130 | 0 | 1 | 703.30 |  |

## other

Coverage: 3288 rows, 2026-11-30T08:04:14.000Z → 2026-12-28T05:37:11.000Z, 27.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 68 | 1 | 0 | 108.45 | 19 | 5 | 0 | 0 | 0 | 0.0000152828 | 7.04688e-7 | 1.35381e-7 | unset 68 | 48 | 14 |
| learn | 489 | 0 | 0 | 617.60 | 53 | 0 | 0 | 0 | 435 | 0 | 0 | 0 | unset 489 | 0 | 53 |
| sampler | 761 | 276 | 1 | 1252.31 | 532 | 168 | 0 | 0 | 13 | 0.000677769 | 0.00000407637 | 9.66573e-7 | unset 761 | 27 | 364 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 10 | 3 | 0 | 626.18 |  |
| easy | 866 | 9 | 0 | 1271.45 |  |
| industry | 78 | 8 | 0 | 44.49 |  |
| location | 65 | 13 | 0 | 33.78 |  |
| scorer | 879 | 537 | 1 | 652.49 |  |
| worldUncertaintyIndex | 72 | 0 | 0 | 0.41 |  |

## rocket

Coverage: 5143 rows, 2026-11-30T08:09:05.000Z → 2026-12-28T05:30:17.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1315 | 0 | 3 | 1854.63 | 54 | 0 | 0 | 0 | 1248 | 0 | 0 | 0 | dry-run 1314, fallback-no-table 1 | 8 | 54 |
| sampler | 3264 | 101 | 11 | 4102.96 | 3213 | 589 | 0 | 0 | 34 | 0.0024451 | 0.00000637886 | 0.00000113216 | dry-run 3263, fallback-no-table 1 | 4 | 2624 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 564 | 1 | 1 | 661.18 | none 3, samples 559 |

## sloth

Coverage: 9080 rows, 2026-11-30T08:08:00.000Z → 2026-12-28T06:25:16.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 218 | 0 | 0 | 117.38 | 0 | 0 | 0 | 0 | 180 | 0 | 0 | 0 | dry-run 4, fallback-ineligible 100, follow 114 | 38 | 0 |
| Forests | 2211 | 186 | 5 | 1783.39 | 792 | 757 | 0 | 0 | 1232 | 0.0302739 | 0.0000457081 | 0.0000212137 | dry-run 14, fallback-ineligible 467, follow 1730 | 0 | 35 |
| IntelligentDesign | 266 | 0 | 0 | 565.15 | 100 | 43 | 0 | 0 | 0 | 0.000184796 | 0.0000023193 | 5.21421e-7 | dry-run 4, fallback-ineligible 112, fallback-no-table 1, follow 149 | 166 | 57 |
| Lamarck | 419 | 0 | 0 | 353.41 | 31 | 31 | 0 | 0 | 388 | 0.000308596 | 0.000006162 | 0.00000134633 | dry-run 8, fallback-ineligible 190, follow 221 | 0 | 0 |
| Ockham | 402 | 0 | 2 | 335.70 | 125 | 112 | 0 | 0 | 275 | 0.000501581 | 0.0000170503 | 0.00000232147 | dry-run 2, fallback-ineligible 106, follow 294 | 0 | 13 |
| discovery | 244 | 0 | 0 | 204.47 | 17 | 15 | 13 | 91 | 0 | 0.0000724595 | 0.00000255155 | 9.06968e-7 | fallback-ineligible 113, follow 131 | 123 | 2 |
| discoveryReplay | 264 | 0 | 0 | 34.62 | 43 | 36 | 148 | 15 | 1 | 0.000463383 | 0.00000799086 | 0.0000148646 | dry-run 2, fallback-ineligible 55, follow 207 | 57 | 7 |
| sampler | 674 | 18 | 1 | 913.83 | 650 | 40 | 0 | 0 | 20 | 0.0000856447 | 0.0000011048 | 2.5986e-7 | dry-run 11, fallback-ineligible 558, follow 105 | 2 | 610 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 335 | 0 | 2 | 64.85 |  |
| exchange | 274 | 0 | 0 | 97.72 |  |
| fx | 276 | 0 | 0 | 89.41 |  |
| industry | 302 | 0 | 0 | 193.49 |  |
| location | 314 | 1 | 1 | 203.71 |  |
| team | 854 | 0 | 2 | 994.43 | none 16, samples 821 |
| team-ID | 280 | 0 | 0 | 200.48 |  |
| team-backprop | 306 | 0 | 0 | 56.10 |  |
| team-discovery | 271 | 0 | 1 | 112.23 | island 1, no-candidate 3, none 195 |
| team-forests | 300 | 0 | 0 | 1.32 |  |
| team-lamarck | 282 | 4 | 1 | 224.16 |  |
| team-ockham | 290 | 0 | 0 | 1.25 |  |
| team-terminal | 298 | 0 | 0 | 18.76 | samples 250 |
