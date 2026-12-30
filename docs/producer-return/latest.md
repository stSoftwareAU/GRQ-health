# Producer return (producer-return-v1)

Generated: 2026-12-30T09:38:15.000Z | GRQ version: 1.2.317 | Window: 28 days | Half-life: 7 days

Coverage: 19714 rows, 2026-12-02T09:39:44.000Z → 2026-12-30T09:02:29.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-02T09:39:44.000Z | 2026-12-13T14:17:31.000Z | 4240 | 16.81 | 0.189351 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 5.33 | 0.589623 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 4.54 | 0.637794 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-30T07:33:25.000Z | 2154 | 0.09 | 0.991453 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 6 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 4 |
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
| sampler | 5 | 50 | 8 |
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
| Forests | 4 | 40 | 62 |
| Ockham | 1 | 10 | 16 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 39 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.963113425925926 days of ledger coverage, 27 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.897465277777776 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.81603009259259 days of ledger coverage, 27 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1804 rows, 2026-12-02T09:55:36.000Z → 2026-12-30T09:02:29.000Z, 28.0 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 146 | 0 | 0 | 90.07 | 0 | 0 | 0 | 0 | 95 | 0 | 0 | 0 | dry-run 146 | 51 | 0 |
| Forests | 350 | 11 | 0 | 308.40 | 132 | 126 | 0 | 0 | 207 | 0.00386375 | 0.0000306498 | 0.000016833 | dry-run 350 | 0 | 6 |
| IntelligentDesign | 125 | 0 | 1 | 285.03 | 71 | 21 | 0 | 0 | 0 | 0.000327868 | 0.00000372174 | 0.00000113918 | dry-run 125 | 53 | 50 |
| Lamarck | 231 | 0 | 0 | 197.54 | 21 | 21 | 0 | 0 | 210 | 0.000192794 | 0.00000314492 | 0.0000014281 | dry-run 231 | 0 | 0 |
| Ockham | 110 | 0 | 1 | 90.85 | 29 | 28 | 0 | 0 | 80 | 0.000180509 | 0.00000992602 | 0.00000379033 | dry-run 110 | 0 | 1 |
| discovery | 120 | 1 | 0 | 103.19 | 12 | 10 | 5 | 53 | 0 | 0.000024955 | 3.0766e-7 | 3.78362e-7 | dry-run 120 | 49 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 112 | 72 | 0 | 17.47 |  |
| actualsValidation | 110 | 31 | 0 | 8.81 |  |
| fxDaily | 126 | 0 | 0 | 6.82 |  |
| quality | 108 | 25 | 0 | 105.53 | none 26 |
| snapshot | 137 | 1 | 0 | 48.08 | no-candidate 6, none 64, samples 6, skipped 60 |
| validation | 129 | 0 | 1 | 724.93 |  |

## other

Coverage: 3312 rows, 2026-12-02T09:39:44.000Z → 2026-12-30T07:50:37.000Z, 27.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 58 | 1 | 0 | 92.14 | 14 | 3 | 0 | 0 | 0 | 0.0000100374 | 4.17672e-7 | 1.25062e-7 | unset 58 | 43 | 11 |
| learn | 489 | 3 | 0 | 623.41 | 51 | 0 | 0 | 0 | 434 | 0 | 0 | 0 | unset 489 | 0 | 51 |
| sampler | 790 | 272 | 1 | 1282.54 | 558 | 234 | 0 | 0 | 12 | 0.00114176 | 0.0000038144 | 0.00000159744 | unset 790 | 31 | 324 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 9 | 3 | 0 | 530.33 |  |
| easy | 893 | 38 | 0 | 1268.30 |  |
| industry | 71 | 8 | 0 | 40.02 |  |
| location | 62 | 13 | 0 | 31.87 |  |
| scorer | 871 | 474 | 1 | 655.76 |  |
| worldUncertaintyIndex | 69 | 0 | 0 | 0.43 |  |

## rocket

Coverage: 5302 rows, 2026-12-02T10:01:04.000Z → 2026-12-30T07:33:25.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1372 | 35 | 3 | 1863.21 | 77 | 0 | 0 | 0 | 1247 | 0 | 0 | 0 | dry-run 1371, fallback-no-table 1 | 8 | 77 |
| sampler | 3314 | 144 | 11 | 4102.64 | 3226 | 836 | 0 | 0 | 28 | 0.00369828 | 0.00000513836 | 0.00000175878 | dry-run 3313, fallback-no-table 1 | 4 | 2390 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 616 | 58 | 1 | 662.56 | none 4, samples 553 |

## sloth

Coverage: 9296 rows, 2026-12-02T09:41:21.000Z → 2026-12-30T05:16:26.000Z, 27.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 219 | 0 | 0 | 116.92 | 2 | 2 | 0 | 0 | 180 | 0.0000320226 | 0.00000161244 | 5.61878e-7 | fallback-ineligible 88, follow 131 | 37 | 0 |
| Forests | 2289 | 186 | 5 | 1855.83 | 905 | 869 | 0 | 0 | 1197 | 0.0336072 | 0.0000347122 | 0.0000225471 | fallback-ineligible 390, follow 1899 | 0 | 36 |
| IntelligentDesign | 258 | 0 | 0 | 534.43 | 95 | 39 | 0 | 0 | 0 | 0.000172502 | 0.00000171103 | 5.73798e-7 | fallback-ineligible 93, fallback-no-table 1, follow 164 | 163 | 56 |
| Lamarck | 419 | 0 | 0 | 352.24 | 40 | 40 | 0 | 0 | 379 | 0.000467217 | 0.00000644098 | 0.00000244292 | fallback-ineligible 163, follow 256 | 0 | 0 |
| Ockham | 427 | 0 | 2 | 357.72 | 142 | 131 | 0 | 0 | 283 | 0.000813044 | 0.0000112852 | 0.00000380953 | fallback-ineligible 91, follow 336 | 0 | 11 |
| discovery | 235 | 1 | 0 | 198.28 | 21 | 19 | 16 | 91 | 0 | 0.0000731557 | 0.00000144387 | 8.09779e-7 | fallback-ineligible 89, follow 146 | 106 | 2 |
| discoveryReplay | 350 | 3 | 0 | 43.28 | 55 | 48 | 237 | 15 | 1 | 0.000579753 | 0.00000951541 | 0.0000134061 | fallback-ineligible 39, follow 311 | 39 | 7 |
| sampler | 597 | 18 | 1 | 808.14 | 577 | 56 | 0 | 0 | 16 | 0.000237411 | 0.00000438652 | 9.54552e-7 | fallback-ineligible 475, follow 122 | 2 | 521 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 339 | 0 | 2 | 67.01 |  |
| exchange | 289 | 0 | 0 | 106.23 |  |
| fx | 286 | 0 | 0 | 90.72 |  |
| industry | 318 | 0 | 0 | 204.04 |  |
| location | 328 | 4 | 1 | 211.56 |  |
| team | 872 | 23 | 2 | 989.34 | none 14, samples 815 |
| team-ID | 282 | 1 | 0 | 204.59 |  |
| team-backprop | 322 | 0 | 0 | 59.99 |  |
| team-discovery | 276 | 0 | 1 | 116.05 | island 2, no-candidate 7, none 215 |
| team-forests | 296 | 0 | 0 | 1.31 |  |
| team-lamarck | 280 | 6 | 1 | 223.73 |  |
| team-ockham | 302 | 0 | 0 | 1.34 |  |
| team-terminal | 312 | 0 | 0 | 20.09 | samples 264 |
