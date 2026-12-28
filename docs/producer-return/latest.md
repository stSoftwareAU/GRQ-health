# Producer return (producer-return-v1)

Generated: 2026-12-28T01:04:57.000Z | GRQ version: 1.2.291 | Window: 28 days | Half-life: 7 days

Coverage: 19370 rows, 2026-11-30T01:06:03.000Z → 2026-12-27T23:55:13.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-30T01:06:03.000Z | 2026-12-13T14:17:31.000Z | 5144 | 14.45 | 0.239114 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 2.98 | 0.744582 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 2.19 | 0.805412 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-27T23:55:13.000Z | 997 | 0.05 | 0.995216 |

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
| Lamarck | 2 | 20 | 9 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 62 |
| Ockham | 1 | 10 | 12 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 48 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.892708333333335 days of ledger coverage, 25 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.94136574074074 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.939942129629628 days of ledger coverage, 25 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1849 rows, 2026-11-30T01:06:03.000Z → 2026-12-27T22:31:33.000Z, 27.9 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 148 | 0 | 0 | 90.87 | 0 | 0 | 0 | 0 | 98 | 0 | 0 | 0 | dry-run 148 | 50 | 0 |
| Forests | 364 | 11 | 0 | 317.64 | 131 | 125 | 0 | 0 | 222 | 0.00367216 | 0.0000424281 | 0.0000150628 | dry-run 364 | 0 | 6 |
| IntelligentDesign | 127 | 0 | 1 | 292.95 | 72 | 17 | 0 | 0 | 0 | 0.000285141 | 0.00000529987 | 7.85466e-7 | dry-run 127 | 54 | 55 |
| Lamarck | 235 | 0 | 0 | 200.14 | 25 | 24 | 0 | 0 | 210 | 0.000183832 | 0.00000476779 | 0.00000121215 | dry-run 235 | 0 | 1 |
| Ockham | 110 | 0 | 1 | 90.18 | 26 | 25 | 0 | 0 | 83 | 0.000177387 | 0.0000168074 | 0.0000036131 | dry-run 110 | 0 | 1 |
| discovery | 125 | 0 | 0 | 107.48 | 12 | 10 | 3 | 52 | 0 | 0.000024955 | 4.48366e-7 | 4.37157e-7 | dry-run 125 | 58 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 118 | 89 | 0 | 16.74 |  |
| actualsValidation | 113 | 44 | 0 | 8.80 |  |
| fxDaily | 129 | 0 | 0 | 6.88 |  |
| quality | 117 | 20 | 0 | 104.41 | none 28 |
| snapshot | 134 | 0 | 0 | 43.93 | no-candidate 2, none 69, samples 4, skipped 59 |
| validation | 129 | 0 | 1 | 697.15 |  |

## other

Coverage: 3293 rows, 2026-11-30T01:10:17.000Z → 2026-12-27T23:27:49.000Z, 27.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 69 | 1 | 0 | 109.69 | 20 | 5 | 0 | 0 | 0 | 0.0000152828 | 7.04688e-7 | 1.32854e-7 | unset 69 | 48 | 15 |
| learn | 493 | 0 | 0 | 625.69 | 54 | 0 | 0 | 0 | 438 | 0 | 0 | 0 | unset 493 | 0 | 54 |
| sampler | 763 | 276 | 1 | 1263.44 | 534 | 162 | 0 | 0 | 13 | 0.000547797 | 0.00000330789 | 7.64625e-7 | unset 763 | 27 | 372 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 10 | 3 | 0 | 626.18 |  |
| easy | 863 | 9 | 0 | 1268.21 |  |
| industry | 80 | 8 | 0 | 45.78 |  |
| location | 66 | 13 | 0 | 34.44 |  |
| scorer | 876 | 545 | 1 | 651.79 |  |
| worldUncertaintyIndex | 73 | 0 | 0 | 0.42 |  |

## rocket

Coverage: 5128 rows, 2026-11-30T01:19:39.000Z → 2026-12-27T23:55:13.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1312 | 0 | 3 | 1857.27 | 52 | 0 | 0 | 0 | 1247 | 0 | 0 | 0 | dry-run 1311, fallback-no-table 1 | 8 | 52 |
| sampler | 3254 | 101 | 11 | 4094.03 | 3202 | 545 | 0 | 0 | 35 | 0.00213316 | 0.00000643308 | 9.83719e-7 | dry-run 3253, fallback-no-table 1 | 4 | 2657 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 562 | 2 | 1 | 659.62 | none 3, samples 556 |

## sloth

Coverage: 9100 rows, 2026-11-30T01:06:26.000Z → 2026-12-27T23:39:57.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 224 | 0 | 0 | 121.37 | 0 | 0 | 0 | 0 | 184 | 0 | 0 | 0 | dry-run 11, fallback-ineligible 100, follow 113 | 40 | 0 |
| Forests | 2211 | 186 | 5 | 1783.10 | 787 | 751 | 0 | 0 | 1237 | 0.0300786 | 0.000047151 | 0.0000210503 | dry-run 25, fallback-ineligible 467, follow 1719 | 0 | 36 |
| IntelligentDesign | 264 | 0 | 0 | 560.92 | 98 | 41 | 0 | 0 | 0 | 0.000171398 | 0.00000223449 | 4.7531e-7 | dry-run 5, fallback-ineligible 112, fallback-no-table 1, follow 146 | 166 | 57 |
| Lamarck | 424 | 0 | 0 | 358.52 | 33 | 33 | 0 | 0 | 391 | 0.000317891 | 0.00000649812 | 0.00000133317 | dry-run 15, fallback-ineligible 190, follow 219 | 0 | 0 |
| Ockham | 402 | 0 | 2 | 335.59 | 123 | 110 | 0 | 0 | 277 | 0.000466668 | 0.0000175879 | 0.00000211698 | dry-run 5, fallback-ineligible 106, follow 291 | 0 | 13 |
| discovery | 242 | 0 | 0 | 201.85 | 17 | 15 | 9 | 91 | 0 | 0.0000724595 | 0.00000349772 | 9.74329e-7 | dry-run 4, fallback-ineligible 113, follow 125 | 125 | 2 |
| discoveryReplay | 252 | 0 | 0 | 34.19 | 43 | 36 | 132 | 15 | 1 | 0.000463383 | 0.00000861603 | 0.0000155106 | dry-run 6, fallback-ineligible 55, follow 191 | 61 | 7 |
| sampler | 687 | 18 | 1 | 930.83 | 662 | 39 | 0 | 0 | 21 | 0.0000856447 | 0.0000011579 | 2.55109e-7 | dry-run 25, fallback-ineligible 558, follow 104 | 2 | 623 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 332 | 0 | 2 | 64.39 |  |
| exchange | 275 | 0 | 0 | 98.02 |  |
| fx | 278 | 0 | 0 | 90.34 |  |
| industry | 301 | 0 | 0 | 192.64 |  |
| location | 315 | 1 | 1 | 204.35 |  |
| team | 854 | 1 | 2 | 995.57 | none 16, samples 820 |
| team-ID | 280 | 0 | 0 | 200.48 |  |
| team-backprop | 304 | 0 | 0 | 55.87 |  |
| team-discovery | 277 | 0 | 1 | 112.91 | island 1, no-candidate 3, none 193 |
| team-forests | 302 | 0 | 0 | 1.33 |  |
| team-lamarck | 284 | 4 | 1 | 225.73 |  |
| team-ockham | 293 | 0 | 0 | 1.26 |  |
| team-terminal | 299 | 0 | 0 | 18.83 | samples 251 |
