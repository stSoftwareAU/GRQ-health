# Producer return (producer-return-v1)

Generated: 2026-12-30T15:46:38.000Z | GRQ version: 1.2.317 | Window: 28 days | Half-life: 7 days

Coverage: 19838 rows, 2026-12-02T15:48:10.000Z → 2026-12-30T14:34:27.000Z, 27.9 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-02T15:48:10.000Z | 2026-12-13T14:17:31.000Z | 4143 | 17.06 | 0.184614 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 5.59 | 0.574875 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 4.80 | 0.62184 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-30T14:34:27.000Z | 2328 | 0.05 | 0.995049 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 5 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 8 |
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
| Lamarck | 2 | 20 | 12 |
| Backprop | 1 | 10 | 7 |
| Forests | 4 | 40 | 63 |
| Ockham | 1 | 10 | 16 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 37 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.71559027777778 days of ledger coverage, 27 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.94880787037037 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.923425925925926 days of ledger coverage, 27 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1786 rows, 2026-12-02T15:52:02.000Z → 2026-12-30T09:02:29.000Z, 27.7 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 144 | 0 | 0 | 88.80 | 0 | 0 | 0 | 0 | 93 | 0 | 0 | 0 | dry-run 144 | 51 | 0 |
| Forests | 345 | 11 | 0 | 304.06 | 129 | 123 | 0 | 0 | 205 | 0.0038252 | 0.0000306498 | 0.0000169969 | dry-run 345 | 0 | 6 |
| IntelligentDesign | 124 | 0 | 1 | 282.31 | 70 | 21 | 0 | 0 | 0 | 0.000327868 | 0.00000372174 | 0.00000115743 | dry-run 124 | 53 | 49 |
| Lamarck | 228 | 0 | 0 | 194.96 | 21 | 21 | 0 | 0 | 207 | 0.000192794 | 0.00000314492 | 0.00000145178 | dry-run 228 | 0 | 0 |
| Ockham | 109 | 0 | 1 | 90.04 | 29 | 28 | 0 | 0 | 79 | 0.000180509 | 0.00000992602 | 0.0000038663 | dry-run 109 | 0 | 1 |
| discovery | 119 | 1 | 0 | 101.99 | 12 | 10 | 5 | 53 | 0 | 0.000024955 | 3.0766e-7 | 3.77992e-7 | dry-run 119 | 48 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 111 | 71 | 0 | 17.08 |  |
| actualsValidation | 109 | 30 | 0 | 8.78 |  |
| fxDaily | 125 | 0 | 0 | 6.81 |  |
| quality | 108 | 25 | 0 | 105.53 | none 26 |
| snapshot | 136 | 1 | 0 | 47.78 | no-candidate 6, none 63, samples 6, skipped 60 |
| validation | 128 | 0 | 1 | 717.14 |  |

## other

Coverage: 3339 rows, 2026-12-02T15:54:51.000Z → 2026-12-30T12:24:37.000Z, 27.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 58 | 1 | 0 | 90.95 | 14 | 3 | 0 | 0 | 0 | 0.0000105521 | 7.70872e-7 | 2.14321e-7 | unset 58 | 43 | 11 |
| learn | 490 | 5 | 0 | 625.26 | 51 | 0 | 0 | 0 | 433 | 0 | 0 | 0 | unset 490 | 0 | 51 |
| sampler | 812 | 291 | 1 | 1290.15 | 560 | 242 | 0 | 0 | 13 | 0.00117841 | 0.00000364753 | 0.00000162952 | unset 812 | 31 | 318 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 9 | 3 | 0 | 530.33 |  |
| easy | 904 | 53 | 0 | 1263.46 |  |
| industry | 72 | 11 | 0 | 39.32 |  |
| location | 62 | 13 | 0 | 31.87 |  |
| scorer | 864 | 467 | 1 | 650.02 |  |
| worldUncertaintyIndex | 68 | 0 | 0 | 0.46 |  |

## rocket

Coverage: 5315 rows, 2026-12-02T15:48:10.000Z → 2026-12-30T14:34:27.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1375 | 40 | 3 | 1860.20 | 79 | 0 | 0 | 0 | 1243 | 0 | 0 | 0 | dry-run 1374, fallback-no-table 1 | 8 | 79 |
| sampler | 3329 | 161 | 11 | 4103.35 | 3224 | 859 | 0 | 0 | 28 | 0.0038395 | 0.00000510016 | 0.00000183674 | dry-run 3328, fallback-no-table 1 | 4 | 2365 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 611 | 58 | 1 | 656.71 | none 4, samples 548 |

## sloth

Coverage: 9398 rows, 2026-12-02T15:52:24.000Z → 2026-12-30T14:02:08.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 221 | 0 | 0 | 118.78 | 2 | 2 | 0 | 0 | 180 | 0.0000320226 | 0.00000143451 | 5.49437e-7 | fallback-ineligible 87, follow 134 | 39 | 0 |
| Forests | 2304 | 186 | 5 | 1870.38 | 922 | 885 | 0 | 0 | 1195 | 0.0340698 | 0.0000334699 | 0.0000226169 | fallback-ineligible 376, follow 1928 | 0 | 37 |
| IntelligentDesign | 260 | 2 | 0 | 532.80 | 95 | 40 | 0 | 0 | 0 | 0.000179359 | 0.00000172573 | 6.03941e-7 | fallback-ineligible 91, fallback-no-table 1, follow 168 | 163 | 55 |
| Lamarck | 426 | 0 | 0 | 358.52 | 47 | 47 | 0 | 0 | 379 | 0.000499996 | 0.00000617032 | 0.00000256297 | fallback-ineligible 161, follow 265 | 0 | 0 |
| Ockham | 436 | 0 | 2 | 365.47 | 148 | 137 | 0 | 0 | 286 | 0.000848643 | 0.0000104694 | 0.00000390169 | fallback-ineligible 91, follow 345 | 0 | 11 |
| discovery | 235 | 2 | 0 | 198.10 | 23 | 21 | 16 | 91 | 0 | 0.0000878868 | 0.00000165723 | 9.60057e-7 | fallback-ineligible 86, follow 149 | 103 | 2 |
| discoveryReplay | 367 | 11 | 0 | 45.98 | 57 | 50 | 248 | 15 | 1 | 0.00058448 | 0.00000855464 | 0.0000123069 | fallback-ineligible 35, follow 332 | 35 | 7 |
| sampler | 586 | 20 | 1 | 790.55 | 566 | 57 | 0 | 0 | 14 | 0.000237411 | 0.00000424869 | 9.82244e-7 | fallback-ineligible 461, follow 125 | 2 | 509 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 340 | 0 | 2 | 68.76 |  |
| exchange | 294 | 0 | 0 | 107.69 |  |
| fx | 287 | 2 | 0 | 90.61 |  |
| industry | 319 | 2 | 0 | 203.87 |  |
| location | 330 | 7 | 1 | 211.31 |  |
| team | 905 | 57 | 2 | 991.46 | none 14, samples 813 |
| team-ID | 287 | 4 | 0 | 206.40 |  |
| team-backprop | 323 | 0 | 0 | 60.13 |  |
| team-discovery | 278 | 2 | 1 | 115.78 | island 2, no-candidate 7, none 216 |
| team-forests | 298 | 0 | 0 | 1.32 |  |
| team-lamarck | 283 | 8 | 1 | 226.07 |  |
| team-ockham | 305 | 0 | 0 | 1.35 |  |
| team-terminal | 314 | 1 | 0 | 20.34 | samples 264 |
