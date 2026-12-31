# Producer return (producer-return-v1)

Generated: 2026-12-31T11:18:36.000Z | GRQ version: 1.2.327 | Window: 28 days | Half-life: 7 days

Coverage: 19860 rows, 2026-12-03T11:19:05.000Z → 2026-12-31T10:11:29.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-03T11:19:05.000Z | 2026-12-13T14:17:31.000Z | 3830 | 17.88 | 0.17032 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 6.40 | 0.530363 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 5.61 | 0.573693 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-31T10:11:29.000Z | 2681 | 0.05 | 0.995395 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 5 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 10 |
| Backprop | 1 | 10 | 4 |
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
| Ockham | 1 | 10 | 18 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 34 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.923483796296296 days of ledger coverage, 28 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.91465277777778 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.952881944444446 days of ledger coverage, 28 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1773 rows, 2026-12-03T11:28:42.000Z → 2026-12-31T09:38:31.000Z, 27.9 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 143 | 0 | 0 | 88.49 | 0 | 0 | 0 | 0 | 91 | 0 | 0 | 0 | dry-run 143 | 52 | 0 |
| Forests | 346 | 11 | 0 | 307.71 | 131 | 126 | 0 | 0 | 204 | 0.00375742 | 0.000024892 | 0.0000162818 | dry-run 346 | 0 | 5 |
| IntelligentDesign | 123 | 0 | 1 | 280.40 | 70 | 21 | 0 | 0 | 0 | 0.000327868 | 0.00000348838 | 0.00000118738 | dry-run 123 | 52 | 49 |
| Lamarck | 226 | 0 | 0 | 194.13 | 24 | 24 | 0 | 0 | 202 | 0.000245185 | 0.00000396403 | 0.00000195967 | dry-run 226 | 0 | 0 |
| Ockham | 106 | 0 | 1 | 87.93 | 29 | 28 | 0 | 0 | 76 | 0.000180509 | 0.00000836464 | 0.00000385202 | dry-run 106 | 0 | 1 |
| discovery | 116 | 1 | 0 | 98.87 | 12 | 10 | 5 | 53 | 0 | 0.000024955 | 2.84978e-7 | 3.63057e-7 | dry-run 116 | 45 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 109 | 68 | 0 | 17.14 |  |
| actualsValidation | 107 | 27 | 0 | 8.78 |  |
| fxDaily | 129 | 0 | 0 | 6.84 |  |
| quality | 107 | 28 | 0 | 108.11 | none 25 |
| snapshot | 133 | 1 | 0 | 46.80 | no-candidate 6, none 60, samples 6, skipped 60 |
| validation | 128 | 0 | 1 | 733.22 |  |

## other

Coverage: 3340 rows, 2026-12-03T11:44:42.000Z → 2026-12-31T09:15:39.000Z, 27.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 55 | 1 | 0 | 86.80 | 14 | 2 | 0 | 0 | 0 | 0.0000082751 | 6.72362e-7 | 2.12978e-7 | unset 55 | 40 | 12 |
| learn | 486 | 5 | 0 | 623.28 | 47 | 0 | 0 | 0 | 433 | 0 | 0 | 0 | unset 486 | 0 | 47 |
| sampler | 822 | 280 | 1 | 1297.99 | 572 | 273 | 0 | 0 | 12 | 0.00122343 | 0.00000319723 | 0.00000164939 | unset 822 | 30 | 299 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 11 | 4 | 1 | 615.77 |  |
| easy | 904 | 53 | 0 | 1261.07 |  |
| industry | 69 | 11 | 0 | 37.64 |  |
| location | 59 | 13 | 0 | 29.93 |  |
| scorer | 871 | 444 | 1 | 655.28 |  |
| worldUncertaintyIndex | 63 | 0 | 0 | 0.45 |  |

## rocket

Coverage: 5333 rows, 2026-12-03T11:19:05.000Z → 2026-12-31T09:16:11.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1379 | 40 | 3 | 1852.33 | 80 | 0 | 0 | 0 | 1246 | 0 | 0 | 0 | dry-run 1378, fallback-no-table 1 | 8 | 80 |
| sampler | 3344 | 161 | 11 | 4113.88 | 3239 | 951 | 0 | 0 | 28 | 0.00417955 | 0.00000473285 | 0.00000199492 | dry-run 3343, fallback-no-table 1 | 4 | 2288 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 610 | 58 | 1 | 662.94 | none 4, samples 547 |

## sloth

Coverage: 9414 rows, 2026-12-03T11:19:20.000Z → 2026-12-31T10:11:29.000Z, 28.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 222 | 0 | 0 | 118.97 | 2 | 2 | 0 | 0 | 180 | 0.0000320226 | 0.00000128629 | 5.55452e-7 | fallback-ineligible 83, follow 139 | 40 | 0 |
| Forests | 2321 | 186 | 5 | 1889.06 | 946 | 907 | 0 | 0 | 1188 | 0.0340561 | 0.0000302729 | 0.0000222747 | fallback-ineligible 342, follow 1979 | 0 | 39 |
| IntelligentDesign | 264 | 2 | 0 | 535.39 | 100 | 43 | 0 | 0 | 0 | 0.00020971 | 0.00000179207 | 7.32108e-7 | fallback-ineligible 84, fallback-no-table 1, follow 179 | 162 | 57 |
| Lamarck | 416 | 0 | 0 | 349.15 | 53 | 53 | 0 | 0 | 363 | 0.000551125 | 0.00000602314 | 0.00000286939 | fallback-ineligible 139, follow 277 | 0 | 0 |
| Ockham | 437 | 0 | 2 | 366.04 | 153 | 142 | 0 | 0 | 282 | 0.000949729 | 0.0000108616 | 0.00000448055 | fallback-ineligible 84, follow 353 | 0 | 11 |
| discovery | 231 | 2 | 0 | 195.14 | 23 | 21 | 17 | 91 | 0 | 0.0000878868 | 0.00000145913 | 9.25558e-7 | fallback-ineligible 77, follow 154 | 98 | 2 |
| discoveryReplay | 386 | 11 | 0 | 49.25 | 63 | 53 | 271 | 15 | 1 | 0.000585016 | 0.00000735424 | 0.0000107921 | fallback-ineligible 25, follow 361 | 25 | 10 |
| sampler | 562 | 21 | 1 | 757.03 | 542 | 64 | 0 | 0 | 13 | 0.000268796 | 0.00000396515 | 0.00000116866 | fallback-ineligible 427, follow 135 | 2 | 478 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 345 | 0 | 2 | 70.07 |  |
| exchange | 286 | 0 | 0 | 106.39 |  |
| fx | 294 | 2 | 0 | 92.79 |  |
| industry | 326 | 2 | 0 | 208.31 |  |
| location | 333 | 7 | 1 | 213.28 |  |
| team | 900 | 57 | 2 | 989.25 | none 14, samples 808 |
| team-ID | 288 | 4 | 0 | 207.43 |  |
| team-backprop | 322 | 0 | 0 | 60.43 |  |
| team-discovery | 273 | 2 | 1 | 113.48 | island 2, no-candidate 7, none 220 |
| team-forests | 303 | 0 | 0 | 1.35 |  |
| team-lamarck | 284 | 8 | 1 | 227.12 |  |
| team-ockham | 308 | 0 | 0 | 1.37 |  |
| team-terminal | 313 | 1 | 0 | 20.60 | samples 263 |
