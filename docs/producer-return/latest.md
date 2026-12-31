# Producer return (producer-return-v1)

Generated: 2026-12-30T22:34:39.000Z | GRQ version: 1.2.320 | Window: 28 days | Half-life: 7 days

Coverage: 19834 rows, 2026-12-02T22:36:35.000Z → 2026-12-30T21:08:58.000Z, 27.9 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-02T22:40:19.000Z | 2026-12-13T14:17:31.000Z | 4036 | 17.35 | 0.179507 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 5.87 | 0.55897 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 5.08 | 0.604636 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-30T21:08:58.000Z | 2446 | 0.06 | 0.994125 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 5 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 9 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 48 |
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
| sampler | 5 | 50 | 9 |
| discovery | 1 | 10 | 8 |
| team | 1 | 10 | 10 |
| team-ID | 1 | 10 | 10 |
| team-discovery | 1 | 10 | 10 |
| team-terminal | 1 | 10 | 10 |
| team-lamarck | 1 | 10 | 10 |
| team-backprop | 1 | 10 | 10 |
| team-forests | 1 | 10 | 10 |
| team-ockham | 1 | 10 | 10 |
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 13 |
| Backprop | 1 | 10 | 7 |
| Forests | 4 | 40 | 63 |
| Ockham | 1 | 10 | 17 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 35 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.75810185185185 days of ledger coverage, 27 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.929479166666667 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.92167824074074 days of ledger coverage, 27 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1772 rows, 2026-12-02T22:58:19.000Z → 2026-12-30T17:09:59.000Z, 27.8 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 144 | 0 | 0 | 88.80 | 0 | 0 | 0 | 0 | 93 | 0 | 0 | 0 | dry-run 144 | 51 | 0 |
| Forests | 344 | 11 | 0 | 303.07 | 129 | 124 | 0 | 0 | 204 | 0.00383721 | 0.0000303153 | 0.0000171286 | dry-run 344 | 0 | 5 |
| IntelligentDesign | 124 | 0 | 1 | 282.31 | 70 | 21 | 0 | 0 | 0 | 0.000327868 | 0.00000372174 | 0.00000117061 | dry-run 124 | 53 | 49 |
| Lamarck | 226 | 0 | 0 | 194.08 | 23 | 23 | 0 | 0 | 203 | 0.000242433 | 0.00000424012 | 0.00000193976 | dry-run 226 | 0 | 0 |
| Ockham | 107 | 0 | 1 | 88.41 | 29 | 28 | 0 | 0 | 77 | 0.000180509 | 0.00000992602 | 0.00000395249 | dry-run 107 | 0 | 1 |
| discovery | 118 | 1 | 0 | 100.84 | 12 | 10 | 5 | 53 | 0 | 0.000024955 | 3.0766e-7 | 3.77664e-7 | dry-run 118 | 47 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 109 | 69 | 0 | 16.98 |  |
| actualsValidation | 108 | 29 | 0 | 8.77 |  |
| fxDaily | 125 | 0 | 0 | 6.81 |  |
| quality | 105 | 25 | 0 | 103.76 | none 25 |
| snapshot | 134 | 1 | 0 | 47.16 | no-candidate 6, none 61, samples 6, skipped 60 |
| validation | 128 | 0 | 1 | 723.43 |  |

## other

Coverage: 3345 rows, 2026-12-02T22:36:35.000Z → 2026-12-30T21:08:58.000Z, 27.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 57 | 1 | 0 | 90.41 | 15 | 3 | 0 | 0 | 0 | 0.0000105521 | 6.72362e-7 | 2.11989e-7 | unset 57 | 41 | 12 |
| learn | 490 | 5 | 0 | 626.70 | 50 | 0 | 0 | 0 | 434 | 0 | 0 | 0 | unset 490 | 0 | 50 |
| sampler | 814 | 291 | 1 | 1277.88 | 564 | 250 | 0 | 0 | 12 | 0.00118478 | 0.00000350523 | 0.00000164033 | unset 814 | 30 | 314 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 9 | 3 | 0 | 530.33 |  |
| easy | 908 | 53 | 0 | 1268.07 |  |
| industry | 71 | 11 | 0 | 38.71 |  |
| location | 62 | 13 | 0 | 31.89 |  |
| scorer | 867 | 459 | 1 | 651.81 |  |
| worldUncertaintyIndex | 67 | 0 | 0 | 0.46 |  |

## rocket

Coverage: 5315 rows, 2026-12-02T22:40:19.000Z → 2026-12-30T20:58:46.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1376 | 40 | 3 | 1857.88 | 80 | 0 | 0 | 0 | 1243 | 0 | 0 | 0 | dry-run 1375, fallback-no-table 1 | 8 | 80 |
| sampler | 3330 | 161 | 11 | 4103.18 | 3225 | 884 | 0 | 0 | 28 | 0.00398501 | 0.00000503079 | 0.00000190996 | dry-run 3329, fallback-no-table 1 | 4 | 2341 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 609 | 58 | 1 | 658.18 | none 4, samples 546 |

## sloth

Coverage: 9402 rows, 2026-12-02T22:37:28.000Z → 2026-12-30T20:44:41.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 219 | 0 | 0 | 117.81 | 2 | 2 | 0 | 0 | 178 | 0.0000320226 | 0.00000143451 | 5.60372e-7 | fallback-ineligible 85, follow 134 | 39 | 0 |
| Forests | 2306 | 186 | 5 | 1873.41 | 928 | 890 | 0 | 0 | 1191 | 0.0341657 | 0.0000325915 | 0.0000225911 | fallback-ineligible 364, follow 1942 | 0 | 38 |
| IntelligentDesign | 262 | 2 | 0 | 534.34 | 98 | 42 | 0 | 0 | 0 | 0.000191652 | 0.00000173889 | 6.58467e-7 | fallback-ineligible 87, fallback-no-table 1, follow 174 | 162 | 56 |
| Lamarck | 424 | 0 | 0 | 357.19 | 51 | 51 | 0 | 0 | 373 | 0.000546635 | 0.0000064465 | 0.00000281712 | fallback-ineligible 154, follow 270 | 0 | 0 |
| Ockham | 437 | 0 | 2 | 366.36 | 151 | 140 | 0 | 0 | 284 | 0.000908879 | 0.0000109198 | 0.0000042185 | fallback-ineligible 89, follow 348 | 0 | 11 |
| discovery | 233 | 2 | 0 | 196.41 | 23 | 21 | 16 | 91 | 0 | 0.0000878868 | 0.00000160822 | 9.56365e-7 | fallback-ineligible 83, follow 150 | 101 | 2 |
| discoveryReplay | 379 | 11 | 0 | 48.14 | 61 | 52 | 260 | 15 | 1 | 0.000584926 | 0.0000077535 | 0.0000113772 | fallback-ineligible 31, follow 348 | 31 | 9 |
| sampler | 581 | 20 | 1 | 783.31 | 562 | 60 | 0 | 0 | 13 | 0.000268796 | 0.00000451948 | 0.00000113392 | fallback-ineligible 452, follow 129 | 2 | 502 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 338 | 0 | 2 | 68.47 |  |
| exchange | 290 | 0 | 0 | 106.64 |  |
| fx | 290 | 2 | 0 | 91.98 |  |
| industry | 323 | 2 | 0 | 206.33 |  |
| location | 329 | 7 | 1 | 210.68 |  |
| team | 898 | 57 | 2 | 984.22 | none 14, samples 806 |
| team-ID | 289 | 4 | 0 | 207.92 |  |
| team-backprop | 322 | 0 | 0 | 59.87 |  |
| team-discovery | 280 | 2 | 1 | 116.33 | island 2, no-candidate 7, none 219 |
| team-forests | 300 | 0 | 0 | 1.33 |  |
| team-lamarck | 287 | 8 | 1 | 229.50 |  |
| team-ockham | 304 | 0 | 0 | 1.34 |  |
| team-terminal | 311 | 1 | 0 | 20.40 | samples 262 |
