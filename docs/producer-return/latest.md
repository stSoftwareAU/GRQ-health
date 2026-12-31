# Producer return (producer-return-v1)

Generated: 2026-12-31T17:19:51.000Z | GRQ version: 1.2.327 | Window: 28 days | Half-life: 7 days

Coverage: 19890 rows, 2026-12-03T17:21:00.000Z → 2026-12-31T16:05:15.000Z, 27.9 days, hosts: GRQ-10, GRQ-11, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-03T17:21:00.000Z | 2026-12-13T14:17:31.000Z | 3737 | 18.13 | 0.166141 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 6.66 | 0.517351 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 5.86 | 0.559617 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-31T16:05:15.000Z | 2804 | 0.05 | 0.994883 |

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
| Lamarck | 2 | 20 | 14 |
| Backprop | 1 | 10 | 7 |
| Forests | 4 | 40 | 63 |
| Ockham | 1 | 10 | 18 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 33 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.71900462962963 days of ledger coverage, 28 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.947395833333335 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.93309027777778 days of ledger coverage, 28 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1766 rows, 2026-12-03T18:09:13.000Z → 2026-12-31T11:24:35.000Z, 27.7 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 141 | 0 | 0 | 87.88 | 0 | 0 | 0 | 0 | 89 | 0 | 0 | 0 | dry-run 141 | 52 | 0 |
| Forests | 346 | 11 | 0 | 308.03 | 129 | 124 | 0 | 0 | 206 | 0.00367678 | 0.0000240357 | 0.0000160795 | dry-run 346 | 0 | 5 |
| IntelligentDesign | 122 | 0 | 1 | 277.39 | 69 | 21 | 0 | 0 | 0 | 0.000327868 | 0.00000348838 | 0.00000120433 | dry-run 122 | 52 | 48 |
| Lamarck | 225 | 0 | 0 | 193.34 | 24 | 24 | 0 | 0 | 201 | 0.000245185 | 0.00000388239 | 0.00000196802 | dry-run 225 | 0 | 0 |
| Ockham | 107 | 0 | 1 | 88.85 | 29 | 28 | 0 | 0 | 77 | 0.000180509 | 0.00000797559 | 0.00000381821 | dry-run 107 | 0 | 1 |
| discovery | 115 | 1 | 0 | 97.74 | 12 | 10 | 5 | 53 | 0 | 0.000024955 | 2.84978e-7 | 3.62627e-7 | dry-run 115 | 44 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 108 | 67 | 0 | 17.13 |  |
| actualsValidation | 107 | 27 | 0 | 8.78 |  |
| fxDaily | 128 | 0 | 0 | 6.78 |  |
| quality | 107 | 29 | 0 | 110.52 | none 24 |
| snapshot | 133 | 1 | 0 | 47.80 | no-candidate 6, none 60, samples 6, skipped 60 |
| validation | 127 | 0 | 1 | 724.74 |  |

## other

Coverage: 3337 rows, 2026-12-03T17:40:44.000Z → 2026-12-31T14:12:59.000Z, 27.9 days, hosts: GRQ-11, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 53 | 1 | 0 | 83.18 | 12 | 2 | 0 | 0 | 0 | 0.0000082751 | 6.72362e-7 | 2.2001e-7 | unset 53 | 40 | 10 |
| learn | 487 | 5 | 0 | 626.33 | 48 | 0 | 0 | 0 | 433 | 0 | 0 | 0 | unset 487 | 0 | 48 |
| sampler | 822 | 276 | 1 | 1295.12 | 572 | 278 | 0 | 0 | 12 | 0.00124475 | 0.00000319593 | 0.00000168557 | unset 822 | 30 | 294 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 11 | 4 | 1 | 615.77 |  |
| easy | 908 | 54 | 0 | 1266.23 |  |
| industry | 68 | 11 | 0 | 36.94 |  |
| location | 61 | 13 | 0 | 31.19 |  |
| scorer | 865 | 438 | 1 | 649.48 |  |
| worldUncertaintyIndex | 62 | 0 | 0 | 0.44 |  |

## rocket

Coverage: 5336 rows, 2026-12-03T17:21:00.000Z → 2026-12-31T16:05:15.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1390 | 40 | 3 | 1861.78 | 78 | 0 | 0 | 0 | 1260 | 0 | 0 | 0 | dry-run 1389, fallback-no-table 1 | 7 | 78 |
| sampler | 3341 | 161 | 11 | 4107.91 | 3235 | 974 | 0 | 0 | 29 | 0.00419333 | 0.00000457263 | 0.00000200331 | dry-run 3340, fallback-no-table 1 | 4 | 2261 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 605 | 58 | 1 | 657.06 | none 4, samples 542 |

## sloth

Coverage: 9451 rows, 2026-12-03T17:21:15.000Z → 2026-12-31T15:44:54.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 222 | 0 | 0 | 119.47 | 2 | 2 | 0 | 0 | 180 | 0.0000320226 | 0.00000121248 | 5.50113e-7 | fallback-ineligible 80, follow 142 | 40 | 0 |
| Forests | 2330 | 186 | 5 | 1897.87 | 953 | 913 | 0 | 0 | 1190 | 0.0338683 | 0.0000292371 | 0.0000220648 | fallback-ineligible 333, follow 1997 | 0 | 40 |
| IntelligentDesign | 266 | 2 | 0 | 536.86 | 102 | 45 | 0 | 0 | 0 | 0.000238461 | 0.00000202946 | 8.44585e-7 | fallback-ineligible 83, fallback-no-table 1, follow 182 | 162 | 57 |
| Lamarck | 415 | 0 | 0 | 348.27 | 56 | 56 | 0 | 0 | 359 | 0.000567942 | 0.00000591417 | 0.00000294339 | fallback-ineligible 133, follow 282 | 0 | 0 |
| Ockham | 440 | 0 | 2 | 368.38 | 153 | 142 | 0 | 0 | 285 | 0.000949729 | 0.0000101358 | 0.0000044297 | fallback-ineligible 81, follow 359 | 0 | 11 |
| discovery | 233 | 2 | 0 | 198.65 | 24 | 22 | 18 | 91 | 0 | 0.0000888301 | 0.00000131415 | 8.79515e-7 | fallback-ineligible 74, follow 159 | 98 | 2 |
| discoveryReplay | 397 | 11 | 0 | 50.33 | 63 | 53 | 284 | 15 | 1 | 0.000585016 | 0.00000705172 | 0.0000103853 | fallback-ineligible 23, follow 374 | 23 | 10 |
| sampler | 557 | 21 | 1 | 750.54 | 537 | 68 | 0 | 0 | 13 | 0.000277762 | 0.00000362764 | 0.00000120027 | fallback-ineligible 416, follow 141 | 2 | 469 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 347 | 0 | 2 | 70.92 |  |
| exchange | 286 | 0 | 0 | 106.76 |  |
| fx | 292 | 2 | 0 | 91.84 |  |
| industry | 326 | 2 | 0 | 208.20 |  |
| location | 334 | 7 | 1 | 213.88 |  |
| team | 900 | 57 | 2 | 990.56 | none 14, samples 808 |
| team-ID | 293 | 4 | 0 | 211.11 |  |
| team-backprop | 325 | 0 | 0 | 61.44 |  |
| team-discovery | 277 | 2 | 1 | 114.88 | island 2, no-candidate 7, none 225 |
| team-forests | 303 | 0 | 0 | 1.35 |  |
| team-lamarck | 283 | 8 | 1 | 226.41 |  |
| team-ockham | 313 | 0 | 0 | 1.39 |  |
| team-terminal | 312 | 1 | 0 | 20.67 | samples 262 |
