# Producer return (producer-return-v1)

Generated: 2026-12-27T12:31:50.000Z | GRQ version: 1.2.288 | Window: 28 days | Half-life: 7 days

Coverage: 19282 rows, 2026-11-29T12:31:55.000Z → 2026-12-27T11:52:30.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-29T12:33:45.000Z | 2026-12-13T14:17:31.000Z | 5338 | 13.93 | 0.251823 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 2.46 | 0.784158 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 1.66 | 0.848222 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-27T10:23:52.000Z | 728 | 0.09 | 0.991239 |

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
| Forests | 3 | 30 | 51 |
| Ockham | 1 | 10 | 13 |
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
| discovery | 1 | 10 | 7 |
| team | 1 | 10 | 10 |
| team-ID | 1 | 10 | 10 |
| team-discovery | 1 | 10 | 10 |
| team-terminal | 1 | 10 | 10 |
| team-lamarck | 1 | 10 | 10 |
| team-backprop | 1 | 10 | 10 |
| team-forests | 1 | 10 | 10 |
| team-ockham | 1 | 10 | 10 |
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 62 |
| Ockham | 1 | 10 | 11 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 52 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.90138888888889 days of ledger coverage, 24 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.894259259259258 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.871585648148148 days of ledger coverage, 24 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1858 rows, 2026-11-29T12:45:52.000Z → 2026-12-27T10:23:52.000Z, 27.9 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 150 | 0 | 0 | 92.38 | 0 | 0 | 0 | 0 | 99 | 0 | 0 | 0 | dry-run 150 | 51 | 0 |
| Forests | 368 | 11 | 0 | 320.85 | 129 | 124 | 0 | 0 | 228 | 0.00357538 | 0.0000452594 | 0.000014322 | dry-run 368 | 0 | 5 |
| IntelligentDesign | 129 | 0 | 1 | 296.10 | 74 | 18 | 0 | 0 | 0 | 0.000291692 | 0.00000529987 | 7.79992e-7 | dry-run 129 | 54 | 56 |
| Lamarck | 235 | 0 | 0 | 200.05 | 23 | 22 | 0 | 0 | 212 | 0.000181375 | 0.00000555512 | 0.00000118237 | dry-run 235 | 0 | 1 |
| Ockham | 105 | 0 | 1 | 85.59 | 21 | 20 | 0 | 0 | 83 | 0.000133634 | 0.0000268001 | 0.00000273696 | dry-run 105 | 0 | 1 |
| discovery | 127 | 0 | 0 | 109.08 | 12 | 10 | 3 | 52 | 0 | 0.000024955 | 5.03137e-7 | 4.5043e-7 | dry-run 127 | 60 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 120 | 92 | 0 | 16.74 |  |
| actualsValidation | 114 | 46 | 0 | 8.80 |  |
| fxDaily | 132 | 0 | 0 | 7.11 |  |
| quality | 115 | 18 | 0 | 100.36 | none 27 |
| snapshot | 135 | 0 | 0 | 43.18 | no-candidate 2, none 70, samples 4, skipped 59 |
| validation | 128 | 0 | 1 | 685.07 |  |

## other

Coverage: 3272 rows, 2026-11-29T12:45:06.000Z → 2026-12-27T11:52:30.000Z, 28.0 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 71 | 1 | 0 | 110.93 | 21 | 6 | 0 | 0 | 0 | 0.0000177366 | 0.0000013208 | 1.45746e-7 | unset 71 | 49 | 15 |
| learn | 487 | 0 | 0 | 621.67 | 50 | 0 | 0 | 0 | 436 | 0 | 0 | 0 | unset 487 | 0 | 50 |
| sampler | 743 | 277 | 1 | 1252.00 | 514 | 132 | 0 | 0 | 12 | 0.000312328 | 0.00000232794 | 4.33377e-7 | unset 743 | 27 | 382 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 9 | 3 | 0 | 560.23 |  |
| easy | 861 | 9 | 0 | 1267.35 |  |
| industry | 81 | 8 | 0 | 46.48 |  |
| location | 65 | 13 | 0 | 33.79 |  |
| scorer | 881 | 560 | 1 | 655.92 |  |
| worldUncertaintyIndex | 74 | 0 | 0 | 0.42 |  |

## rocket

Coverage: 5125 rows, 2026-11-29T12:33:45.000Z → 2026-12-27T10:01:29.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1311 | 0 | 4 | 1867.04 | 54 | 0 | 0 | 0 | 1243 | 0 | 0 | 0 | dry-run 1310, fallback-no-table 1 | 8 | 54 |
| sampler | 3248 | 101 | 11 | 4089.33 | 3196 | 492 | 0 | 0 | 35 | 0.00161263 | 0.00000628089 | 7.2709e-7 | dry-run 3247, fallback-no-table 1 | 4 | 2704 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 566 | 3 | 2 | 663.13 | none 3, samples 558 |

## sloth

Coverage: 9027 rows, 2026-11-29T12:31:55.000Z → 2026-12-27T09:27:00.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 224 | 0 | 0 | 121.13 | 0 | 0 | 0 | 0 | 185 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 100, follow 110 | 39 | 0 |
| Forests | 2191 | 186 | 5 | 1765.34 | 761 | 726 | 0 | 0 | 1243 | 0.0295152 | 0.000055781 | 0.0000208277 | dry-run 43, fallback-ineligible 467, follow 1681 | 0 | 35 |
| IntelligentDesign | 262 | 0 | 1 | 561.34 | 94 | 39 | 0 | 0 | 0 | 0.000161642 | 0.00000278575 | 4.42735e-7 | dry-run 10, fallback-ineligible 112, fallback-no-table 1, follow 139 | 167 | 55 |
| Lamarck | 425 | 0 | 0 | 359.72 | 28 | 28 | 0 | 0 | 397 | 0.000205808 | 0.00000334683 | 7.0622e-7 | dry-run 26, fallback-ineligible 190, follow 209 | 0 | 0 |
| Ockham | 403 | 0 | 2 | 336.67 | 123 | 110 | 0 | 0 | 278 | 0.000466124 | 0.0000211769 | 0.00000193902 | dry-run 11, fallback-ineligible 106, follow 286 | 0 | 13 |
| discovery | 245 | 0 | 0 | 204.79 | 15 | 13 | 8 | 91 | 0 | 0.0000170929 | 6.63996e-7 | 2.1579e-7 | dry-run 10, fallback-ineligible 113, follow 122 | 131 | 2 |
| discoveryReplay | 217 | 0 | 0 | 32.19 | 43 | 36 | 93 | 15 | 1 | 0.000463383 | 0.0000108086 | 0.0000173443 | dry-run 10, fallback-ineligible 55, follow 152 | 65 | 7 |
| sampler | 706 | 18 | 2 | 955.41 | 679 | 33 | 0 | 0 | 22 | 0.0000856447 | 0.00000162506 | 2.50145e-7 | dry-run 50, fallback-ineligible 558, follow 98 | 2 | 646 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 324 | 0 | 2 | 62.89 |  |
| exchange | 269 | 0 | 0 | 94.92 |  |
| fx | 280 | 0 | 0 | 91.98 |  |
| industry | 295 | 0 | 0 | 188.77 |  |
| location | 312 | 1 | 1 | 202.33 |  |
| team | 854 | 2 | 4 | 994.10 | none 15, samples 819 |
| team-ID | 278 | 0 | 0 | 199.07 |  |
| team-backprop | 296 | 0 | 0 | 54.18 |  |
| team-discovery | 281 | 0 | 0 | 114.13 | island 1, no-candidate 3, none 187 |
| team-forests | 297 | 0 | 0 | 1.30 |  |
| team-lamarck | 279 | 4 | 1 | 220.90 |  |
| team-ockham | 292 | 0 | 0 | 1.25 |  |
| team-terminal | 297 | 0 | 0 | 18.70 | samples 248 |
