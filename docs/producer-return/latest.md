# Producer return (producer-return-v1)

Generated: 2026-12-25T22:31:26.000Z | GRQ version: 1.2.263 | Window: 28 days | Half-life: 7 days

Coverage: 19068 rows, 2026-11-27T22:36:49.000Z → 2026-12-25T21:16:21.000Z, 27.9 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T22:36:49.000Z | 2026-12-13T14:17:31.000Z | 5922 | 12.34 | 0.294577 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 0.87 | 0.917288 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T19:40:16.000Z | 332 | 0.12 | 0.988299 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-25T21:16:21.000Z | 8 | 0.05 | 0.99485 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 7 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 57 |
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
| sampler | 5 | 50 | 7 |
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
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 52 |
| Ockham | 1 | 10 | 8 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 67 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.73175925925926 days of ledger coverage, 22 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.911921296296295 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.94412037037037 days of ledger coverage, 22 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1836 rows, 2026-11-27T22:38:15.000Z → 2026-12-25T16:11:59.000Z, 27.7 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 146 | 0 | 0 | 88.74 | 0 | 0 | 0 | 0 | 98 | 0 | n/a | 0 | dry-run 143, unset 3 | 48 | 0 |
| Forests | 362 | 10 | 1 | 311.81 | 118 | 113 | 0 | 0 | 233 | 0.00265181 | n/a | 0.00000987729 | dry-run 352, unset 10 | 0 | 5 |
| IntelligentDesign | 126 | 0 | 1 | 295.66 | 68 | 14 | 0 | 0 | 0 | 0.000242288 | n/a | 5.08412e-7 | dry-run 122, unset 4 | 57 | 54 |
| Lamarck | 233 | 0 | 0 | 197.62 | 20 | 19 | 0 | 0 | 213 | 0.000112575 | n/a | 5.89062e-7 | dry-run 224, unset 9 | 0 | 1 |
| Ockham | 106 | 0 | 1 | 86.01 | 19 | 18 | 0 | 0 | 86 | 0.0000401172 | n/a | 5.28182e-7 | dry-run 102, unset 4 | 0 | 1 |
| discovery | 127 | 0 | 0 | 106.31 | 7 | 5 | 1 | 51 | 0 | 0.0000178774 | n/a | 4.29437e-7 | dry-run 117, unset 10 | 68 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 119 | 99 | 0 | 16.32 |  |
| actualsValidation | 114 | 49 | 0 | 8.76 |  |
| fxDaily | 127 | 0 | 0 | 6.55 |  |
| quality | 119 | 19 | 1 | 116.39 | none 28 |
| snapshot | 125 | 0 | 0 | 32.59 | none 64, samples 2, skipped 59 |
| validation | 132 | 0 | 2 | 700.65 |  |

## other

Coverage: 3274 rows, 2026-11-27T22:45:07.000Z → 2026-12-25T19:28:53.000Z, 27.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 75 | 1 | 0 | 115.27 | 19 | 5 | 0 | 0 | 0 | 0.000013837 | n/a | 7.06357e-8 | unset 75 | 55 | 14 |
| learn | 487 | 0 | 0 | 624.64 | 46 | 0 | 0 | 0 | 435 | 0 | n/a | 0 | unset 487 | 6 | 46 |
| sampler | 730 | 277 | 1 | 1242.96 | 490 | 84 | 0 | 0 | 12 | 0.000106468 | n/a | 1.49887e-7 | unset 730 | 38 | 406 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 9 | 3 | 0 | 560.23 |  |
| easy | 855 | 9 | 0 | 1262.91 |  |
| industry | 86 | 8 | 0 | 49.26 |  |
| location | 68 | 13 | 0 | 35.70 |  |
| scorer | 883 | 607 | 2 | 651.88 |  |
| worldUncertaintyIndex | 81 | 0 | 0 | 0.41 |  |

## rocket

Coverage: 5082 rows, 2026-11-27T22:40:27.000Z → 2026-12-25T20:33:37.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1279 | 0 | 4 | 1850.38 | 41 | 0 | 0 | 0 | 1211 | 0 | 0 | 0 | dry-run 1231, fallback-no-table 1, unset 47 | 21 | 41 |
| sampler | 3240 | 102 | 14 | 4102.51 | 3128 | 321 | 0 | 0 | 38 | 0.000221802 | 0 | 9.35938e-8 | dry-run 3083, fallback-no-table 2, unset 155 | 57 | 2807 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 563 | 3 | 2 | 658.68 | none 3, samples 547 |

## sloth

Coverage: 8876 rows, 2026-11-27T22:36:49.000Z → 2026-12-25T21:16:21.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 219 | 0 | 0 | 119.09 | 0 | 0 | 0 | 0 | 182 | 0 | n/a | 0 | dry-run 15, fallback-ineligible 100, follow 95, unset 9 | 37 | 0 |
| Forests | 2163 | 186 | 5 | 1742.12 | 719 | 684 | 0 | 0 | 1257 | 0.0252132 | 0.00011501 | 0.0000175638 | dry-run 58, fallback-ineligible 467, follow 1575, unset 63 | 0 | 35 |
| IntelligentDesign | 255 | 0 | 1 | 555.07 | 90 | 37 | 0 | 0 | 0 | 0.0000974972 | n/a | 1.92934e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 121, unset 8 | 164 | 53 |
| Lamarck | 431 | 0 | 0 | 371.44 | 28 | 28 | 0 | 0 | 403 | 0.000233518 | n/a | 5.09672e-7 | dry-run 34, fallback-ineligible 190, follow 185, unset 22 | 0 | 0 |
| Ockham | 407 | 0 | 2 | 340.88 | 127 | 114 | 0 | 0 | 278 | 0.000346941 | n/a | 9.12322e-7 | dry-run 14, fallback-ineligible 106, follow 273, unset 14 | 0 | 13 |
| discovery | 251 | 0 | 0 | 208.82 | 10 | 8 | 6 | 90 | 0 | 0.00000715324 | n/a | 9.70444e-8 | dry-run 12, fallback-ineligible 113, follow 111, unset 15 | 145 | 2 |
| discoveryReplay | 112 | 0 | 0 | 22.38 | 19 | 12 | 10 | 3 | 1 | 0.000343648 | 0 | 0.0000229696 | dry-run 14, fallback-ineligible 55, follow 33, unset 10 | 79 | 7 |
| sampler | 765 | 18 | 4 | 1035.60 | 716 | 20 | 0 | 0 | 25 | 0.0000611798 | 0 | 1.64194e-7 | dry-run 67, fallback-ineligible 558, follow 85, unset 55 | 19 | 696 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 321 | 0 | 2 | 62.58 |  |
| exchange | 265 | 0 | 1 | 91.01 |  |
| fx | 274 | 0 | 0 | 91.47 |  |
| industry | 290 | 0 | 0 | 185.31 |  |
| location | 311 | 1 | 1 | 201.71 |  |
| team | 840 | 2 | 4 | 979.19 | none 15, samples 794 |
| team-ID | 272 | 0 | 0 | 193.21 |  |
| team-backprop | 290 | 0 | 0 | 52.80 |  |
| team-discovery | 273 | 0 | 0 | 108.99 | no-candidate 2, none 164 |
| team-forests | 296 | 0 | 0 | 1.26 |  |
| team-lamarck | 268 | 4 | 1 | 211.26 |  |
| team-ockham | 283 | 0 | 0 | 1.21 |  |
| team-terminal | 290 | 0 | 0 | 18.17 | samples 241 |
