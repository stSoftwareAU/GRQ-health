# Producer return (producer-return-v1)

Generated: 2026-12-31T05:01:09.000Z | GRQ version: 1.2.321 | Window: 28 days | Half-life: 7 days

Coverage: 19840 rows, 2026-12-03T05:01:39.000Z → 2026-12-31T03:47:51.000Z, 27.9 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-03T05:03:34.000Z | 2026-12-13T14:17:31.000Z | 3927 | 17.61 | 0.174799 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 6.14 | 0.544309 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 5.35 | 0.588778 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-31T03:47:51.000Z | 2562 | 0.05 | 0.994972 |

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
| Backprop | 1 | 10 | 8 |
| Forests | 4 | 40 | 63 |
| Ockham | 1 | 10 | 17 |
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

Follow: eligible: 27.842141203703704 days of ledger coverage, 28 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.94875 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.93716435185185 days of ledger coverage, 28 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1781 rows, 2026-12-03T05:30:46.000Z → 2026-12-31T01:43:27.000Z, 27.8 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 145 | 0 | 0 | 90.01 | 0 | 0 | 0 | 0 | 93 | 0 | 0 | 0 | dry-run 145 | 52 | 0 |
| Forests | 346 | 11 | 0 | 306.67 | 131 | 126 | 0 | 0 | 204 | 0.00383873 | 0.0000260221 | 0.0000165162 | dry-run 346 | 0 | 5 |
| IntelligentDesign | 124 | 0 | 1 | 282.75 | 70 | 21 | 0 | 0 | 0 | 0.000327868 | 0.00000348838 | 0.00000117075 | dry-run 124 | 53 | 49 |
| Lamarck | 226 | 0 | 0 | 194.13 | 24 | 24 | 0 | 0 | 202 | 0.000245185 | 0.00000396403 | 0.00000193832 | dry-run 226 | 0 | 0 |
| Ockham | 106 | 0 | 1 | 87.93 | 29 | 28 | 0 | 0 | 76 | 0.000180509 | 0.00000873754 | 0.00000385835 | dry-run 106 | 0 | 1 |
| discovery | 118 | 1 | 0 | 101.27 | 12 | 10 | 5 | 53 | 0 | 0.000024955 | 2.84978e-7 | 3.62944e-7 | dry-run 118 | 47 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 109 | 68 | 0 | 17.14 |  |
| actualsValidation | 108 | 28 | 0 | 8.79 |  |
| fxDaily | 130 | 0 | 0 | 7.03 |  |
| quality | 107 | 28 | 0 | 108.11 | none 25 |
| snapshot | 134 | 1 | 0 | 47.16 | no-candidate 6, none 61, samples 6, skipped 60 |
| validation | 128 | 0 | 1 | 726.10 |  |

## other

Coverage: 3341 rows, 2026-12-03T05:25:06.000Z → 2026-12-31T02:04:40.000Z, 27.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 56 | 1 | 0 | 89.21 | 15 | 3 | 0 | 0 | 0 | 0.0000105521 | 6.72362e-7 | 2.16939e-7 | unset 56 | 40 | 12 |
| learn | 485 | 5 | 0 | 620.50 | 48 | 0 | 0 | 0 | 431 | 0 | 0 | 0 | unset 485 | 0 | 48 |
| sampler | 821 | 286 | 1 | 1293.95 | 571 | 264 | 0 | 0 | 12 | 0.00120435 | 0.00000329988 | 0.00000163561 | unset 821 | 30 | 307 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 9 | 3 | 0 | 530.33 |  |
| easy | 906 | 53 | 0 | 1264.38 |  |
| industry | 70 | 11 | 0 | 38.26 |  |
| location | 61 | 13 | 0 | 31.23 |  |
| scorer | 867 | 451 | 1 | 653.07 |  |
| worldUncertaintyIndex | 66 | 0 | 0 | 0.45 |  |

## rocket

Coverage: 5314 rows, 2026-12-03T05:01:39.000Z → 2026-12-31T03:47:51.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1369 | 40 | 3 | 1843.43 | 79 | 0 | 0 | 0 | 1237 | 0 | 0 | 0 | dry-run 1368, fallback-no-table 1 | 8 | 79 |
| sampler | 3336 | 161 | 11 | 4107.81 | 3231 | 913 | 0 | 0 | 28 | 0.00404902 | 0.00000484701 | 0.00000193949 | dry-run 3335, fallback-no-table 1 | 4 | 2318 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 609 | 58 | 1 | 660.97 | none 4, samples 546 |

## sloth

Coverage: 9404 rows, 2026-12-03T05:10:43.000Z → 2026-12-31T03:40:14.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 220 | 0 | 0 | 118.49 | 2 | 2 | 0 | 0 | 178 | 0.0000320226 | 0.00000135584 | 5.57978e-7 | fallback-ineligible 84, follow 136 | 40 | 0 |
| Forests | 2312 | 186 | 5 | 1880.50 | 936 | 897 | 0 | 0 | 1189 | 0.034153 | 0.0000314272 | 0.0000224538 | fallback-ineligible 353, follow 1959 | 0 | 39 |
| IntelligentDesign | 262 | 2 | 0 | 531.92 | 99 | 43 | 0 | 0 | 0 | 0.000198464 | 0.0000017617 | 6.8967e-7 | fallback-ineligible 85, fallback-no-table 1, follow 176 | 161 | 56 |
| Lamarck | 420 | 0 | 0 | 352.29 | 51 | 51 | 0 | 0 | 369 | 0.000546512 | 0.00000617227 | 0.00000283197 | fallback-ineligible 146, follow 274 | 0 | 0 |
| Ockham | 437 | 0 | 2 | 366.40 | 153 | 142 | 0 | 0 | 282 | 0.000949729 | 0.0000111154 | 0.00000444753 | fallback-ineligible 86, follow 351 | 0 | 11 |
| discovery | 234 | 2 | 0 | 197.65 | 23 | 21 | 16 | 91 | 0 | 0.0000878868 | 0.00000153835 | 9.42635e-7 | fallback-ineligible 82, follow 152 | 102 | 2 |
| discoveryReplay | 379 | 11 | 0 | 48.41 | 63 | 53 | 264 | 15 | 1 | 0.000585016 | 0.00000755647 | 0.0000110911 | fallback-ineligible 25, follow 354 | 25 | 10 |
| sampler | 574 | 20 | 1 | 773.20 | 555 | 64 | 0 | 0 | 13 | 0.000268796 | 0.00000401901 | 0.00000113801 | fallback-ineligible 440, follow 134 | 2 | 491 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 340 | 0 | 2 | 68.92 |  |
| exchange | 287 | 0 | 0 | 106.01 |  |
| fx | 292 | 2 | 0 | 92.24 |  |
| industry | 326 | 2 | 0 | 208.31 |  |
| location | 331 | 7 | 1 | 211.96 |  |
| team | 897 | 57 | 2 | 984.94 | none 14, samples 805 |
| team-ID | 288 | 4 | 0 | 207.44 |  |
| team-backprop | 321 | 0 | 0 | 59.75 |  |
| team-discovery | 277 | 2 | 1 | 115.34 | island 2, no-candidate 7, none 220 |
| team-forests | 301 | 0 | 0 | 1.33 |  |
| team-lamarck | 284 | 8 | 1 | 227.13 |  |
| team-ockham | 309 | 0 | 0 | 1.38 |  |
| team-terminal | 313 | 1 | 0 | 20.68 | samples 263 |
