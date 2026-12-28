# Producer return (producer-return-v1)

Generated: 2026-12-28T20:11:14.000Z | GRQ version: 1.2.302 | Window: 28 days | Half-life: 7 days

Coverage: 19416 rows, 2026-11-30T20:12:55.000Z → 2026-12-28T19:45:20.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-30T20:12:55.000Z | 2026-12-13T14:17:31.000Z | 4823 | 15.25 | 0.22099 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 3.77 | 0.688145 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 2.98 | 0.744364 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-28T19:11:06.000Z | 1385 | 0.04 | 0.995873 |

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
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 49 |
| Ockham | 1 | 10 | 16 |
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
| discovery | 1 | 10 | 8 |
| team | 1 | 10 | 10 |
| team-ID | 1 | 10 | 10 |
| team-discovery | 1 | 10 | 10 |
| team-terminal | 1 | 10 | 10 |
| team-lamarck | 1 | 10 | 10 |
| team-backprop | 1 | 10 | 10 |
| team-forests | 1 | 10 | 10 |
| team-ockham | 1 | 10 | 10 |
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 11 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 64 |
| Ockham | 1 | 10 | 14 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 43 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.78729166666667 days of ledger coverage, 25 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.929699074074072 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.97724537037037 days of ledger coverage, 25 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1822 rows, 2026-11-30T20:31:35.000Z → 2026-12-28T15:25:17.000Z, 27.8 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 146 | 0 | 0 | 89.29 | 0 | 0 | 0 | 0 | 97 | 0 | 0 | 0 | dry-run 146 | 49 | 0 |
| Forests | 356 | 11 | 0 | 311.78 | 128 | 122 | 0 | 0 | 217 | 0.00369874 | 0.0000347738 | 0.0000154977 | dry-run 356 | 0 | 6 |
| IntelligentDesign | 126 | 0 | 1 | 287.72 | 72 | 18 | 0 | 0 | 0 | 0.00028521 | 0.00000371061 | 8.24814e-7 | dry-run 126 | 53 | 54 |
| Lamarck | 231 | 0 | 0 | 197.12 | 19 | 19 | 0 | 0 | 212 | 0.000174988 | 0.0000033859 | 0.00000118385 | dry-run 231 | 0 | 0 |
| Ockham | 111 | 0 | 1 | 91.10 | 27 | 26 | 0 | 0 | 83 | 0.000180302 | 0.0000155716 | 0.00000380855 | dry-run 111 | 0 | 1 |
| discovery | 123 | 0 | 0 | 105.31 | 12 | 10 | 3 | 52 | 0 | 0.000024955 | 4.48366e-7 | 4.38743e-7 | dry-run 123 | 56 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 114 | 81 | 0 | 16.60 |  |
| actualsValidation | 110 | 39 | 0 | 8.78 |  |
| fxDaily | 127 | 0 | 0 | 6.86 |  |
| quality | 114 | 23 | 0 | 104.25 | none 27 |
| snapshot | 135 | 0 | 0 | 46.41 | no-candidate 2, none 68, samples 6, skipped 59 |
| validation | 129 | 0 | 1 | 703.29 |  |

## other

Coverage: 3288 rows, 2026-11-30T20:25:06.000Z → 2026-12-28T15:44:51.000Z, 27.8 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 67 | 1 | 0 | 108.19 | 19 | 4 | 0 | 0 | 0 | 0.0000129878 | 4.80945e-7 | 1.22708e-7 | unset 67 | 47 | 15 |
| learn | 492 | 0 | 0 | 623.68 | 53 | 0 | 0 | 0 | 438 | 0 | 0 | 0 | unset 492 | 0 | 53 |
| sampler | 772 | 277 | 1 | 1266.25 | 541 | 187 | 0 | 0 | 13 | 0.000810782 | 0.00000388248 | 0.0000011438 | unset 772 | 28 | 354 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 10 | 3 | 0 | 626.18 |  |
| easy | 863 | 9 | 0 | 1265.43 |  |
| industry | 78 | 8 | 0 | 44.49 |  |
| location | 64 | 13 | 0 | 33.12 |  |
| scorer | 871 | 521 | 1 | 649.29 |  |
| worldUncertaintyIndex | 71 | 0 | 0 | 0.41 |  |

## rocket

Coverage: 5155 rows, 2026-11-30T20:12:55.000Z → 2026-12-28T18:31:41.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1318 | 0 | 3 | 1852.78 | 57 | 0 | 0 | 0 | 1248 | 0 | 0 | 0 | dry-run 1317, fallback-no-table 1 | 8 | 57 |
| sampler | 3277 | 101 | 11 | 4113.83 | 3227 | 657 | 0 | 0 | 33 | 0.00276132 | 0.00000578327 | 0.0000012883 | dry-run 3276, fallback-no-table 1 | 4 | 2570 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 560 | 1 | 1 | 657.73 | none 4, samples 554 |

## sloth

Coverage: 9151 rows, 2026-11-30T20:18:06.000Z → 2026-12-28T19:45:20.000Z, 28.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 212 | 0 | 0 | 114.39 | 0 | 0 | 0 | 0 | 174 | 0 | 0 | 0 | fallback-ineligible 96, follow 116 | 38 | 0 |
| Forests | 2238 | 186 | 5 | 1808.37 | 820 | 784 | 0 | 0 | 1231 | 0.031143 | 0.0000403322 | 0.0000215089 | fallback-ineligible 459, follow 1779 | 0 | 36 |
| IntelligentDesign | 267 | 0 | 0 | 559.55 | 101 | 44 | 0 | 0 | 0 | 0.00018619 | 0.00000200898 | 5.45333e-7 | fallback-ineligible 109, fallback-no-table 1, follow 157 | 166 | 57 |
| Lamarck | 418 | 0 | 0 | 351.42 | 33 | 33 | 0 | 0 | 385 | 0.00038433 | 0.00000680627 | 0.00000179682 | fallback-ineligible 186, follow 232 | 0 | 0 |
| Ockham | 417 | 0 | 2 | 348.98 | 131 | 119 | 0 | 0 | 284 | 0.000664335 | 0.0000140363 | 0.00000306405 | fallback-ineligible 105, follow 312 | 0 | 12 |
| discovery | 248 | 0 | 0 | 211.09 | 17 | 15 | 16 | 91 | 0 | 0.0000724595 | 0.0000019619 | 8.49459e-7 | fallback-ineligible 112, follow 136 | 124 | 2 |
| discoveryReplay | 278 | 0 | 0 | 36.00 | 44 | 37 | 168 | 15 | 1 | 0.00046395 | 0.00000706786 | 0.0000137268 | fallback-ineligible 50, follow 228 | 50 | 7 |
| sampler | 658 | 18 | 1 | 891.04 | 634 | 45 | 0 | 0 | 20 | 0.000118026 | 0.0000020068 | 3.86069e-7 | fallback-ineligible 547, follow 111 | 2 | 589 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 336 | 0 | 2 | 65.04 |  |
| exchange | 283 | 0 | 0 | 102.58 |  |
| fx | 281 | 0 | 0 | 90.59 |  |
| industry | 305 | 0 | 0 | 195.34 |  |
| location | 314 | 1 | 1 | 203.68 |  |
| team | 859 | 0 | 2 | 999.75 | none 17, samples 824 |
| team-ID | 280 | 0 | 0 | 202.71 |  |
| team-backprop | 311 | 0 | 0 | 57.65 |  |
| team-discovery | 275 | 0 | 1 | 114.54 | island 1, no-candidate 4, none 204 |
| team-forests | 296 | 0 | 0 | 1.30 |  |
| team-lamarck | 287 | 4 | 1 | 228.49 |  |
| team-ockham | 287 | 0 | 0 | 1.25 |  |
| team-terminal | 301 | 0 | 0 | 19.33 | samples 256 |
