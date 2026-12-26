# Producer return (producer-return-v1)

Generated: 2026-12-26T17:28:48.000Z | GRQ version: 1.2.278 | Window: 28 days | Half-life: 7 days

Coverage: 19189 rows, 2026-11-28T17:29:45.000Z → 2026-12-26T16:19:56.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-28T17:32:37.000Z | 2026-12-13T14:17:31.000Z | 5634 | 13.13 | 0.272415 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 1.66 | 0.84828 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 0.87 | 0.917582 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-26T16:19:56.000Z | 361 | 0.05 | 0.995276 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 6 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 56 |
| Ockham | 1 | 10 | 10 |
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
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 60 |
| Ockham | 1 | 10 | 9 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 57 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.742581018518518 days of ledger coverage, 23 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.948055555555555 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.93803240740741 days of ledger coverage, 23 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1844 rows, 2026-11-28T17:52:07.000Z → 2026-12-26T11:41:26.000Z, 27.7 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 148 | 0 | 0 | 90.56 | 0 | 0 | 0 | 0 | 99 | 0 | 0 | 0 | dry-run 148 | 49 | 0 |
| Forests | 365 | 11 | 0 | 316.46 | 123 | 119 | 0 | 0 | 231 | 0.00339072 | 0.0000754552 | 0.0000136501 | dry-run 362, unset 3 | 0 | 4 |
| IntelligentDesign | 127 | 0 | 1 | 294.97 | 70 | 15 | 0 | 0 | 0 | 0.000252482 | 0 | 5.55318e-7 | dry-run 125, unset 2 | 56 | 55 |
| Lamarck | 234 | 0 | 0 | 198.65 | 20 | 19 | 0 | 0 | 214 | 0.000112575 | 0 | 5.66862e-7 | dry-run 230, unset 4 | 0 | 1 |
| Ockham | 104 | 0 | 1 | 84.40 | 19 | 18 | 0 | 0 | 84 | 0.000076192 | 0.0000472799 | 0.00000139657 | dry-run 103, unset 1 | 0 | 1 |
| discovery | 127 | 0 | 0 | 108.02 | 11 | 9 | 2 | 51 | 0 | 0.0000229386 | 5.92056e-7 | 4.56126e-7 | dry-run 124, unset 3 | 63 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 119 | 94 | 0 | 16.42 |  |
| actualsValidation | 114 | 47 | 0 | 8.78 |  |
| fxDaily | 131 | 0 | 0 | 6.81 |  |
| quality | 114 | 16 | 0 | 98.03 | none 28 |
| snapshot | 127 | 0 | 0 | 35.52 | none 64, samples 4, skipped 59 |
| validation | 134 | 0 | 2 | 715.35 |  |

## other

Coverage: 3275 rows, 2026-11-28T17:32:37.000Z → 2026-12-26T15:15:06.000Z, 27.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 73 | 1 | 0 | 112.32 | 19 | 5 | 0 | 0 | 0 | 0.000013837 | n/a | 7.17026e-8 | unset 73 | 53 | 14 |
| learn | 488 | 0 | 0 | 624.12 | 52 | 0 | 0 | 0 | 435 | 0 | 0 | 0 | unset 488 | 0 | 52 |
| sampler | 735 | 277 | 1 | 1250.51 | 507 | 104 | 0 | 0 | 12 | 0.000170307 | 0.00000132563 | 2.3173e-7 | unset 735 | 26 | 403 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 9 | 3 | 0 | 560.23 |  |
| easy | 861 | 9 | 0 | 1268.50 |  |
| industry | 86 | 8 | 0 | 49.39 |  |
| location | 67 | 13 | 0 | 35.07 |  |
| scorer | 880 | 586 | 2 | 649.83 |  |
| worldUncertaintyIndex | 76 | 0 | 0 | 0.40 |  |

## rocket

Coverage: 5112 rows, 2026-11-28T17:34:44.000Z → 2026-12-26T16:19:56.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1296 | 0 | 4 | 1863.39 | 45 | 0 | 0 | 0 | 1237 | 0 | 0 | 0 | dry-run 1278, fallback-no-table 1, unset 17 | 8 | 45 |
| sampler | 3255 | 102 | 14 | 4107.69 | 3196 | 406 | 0 | 0 | 38 | 0.000868113 | 0.00000556665 | 3.77085e-7 | dry-run 3195, fallback-no-table 2, unset 58 | 4 | 2790 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 561 | 3 | 2 | 656.42 | none 3, samples 553 |

## sloth

Coverage: 8958 rows, 2026-11-28T17:29:45.000Z → 2026-12-26T16:00:31.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 219 | 0 | 0 | 118.31 | 0 | 0 | 0 | 0 | 183 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 102, unset 2 | 36 | 0 |
| Forests | 2171 | 186 | 5 | 1748.94 | 727 | 692 | 0 | 0 | 1257 | 0.0284961 | 0.0000877826 | 0.0000202719 | dry-run 58, fallback-ineligible 467, follow 1623, unset 23 | 0 | 35 |
| IntelligentDesign | 256 | 0 | 1 | 556.04 | 91 | 36 | 0 | 0 | 0 | 0.0000946185 | 4.13019e-7 | 1.97735e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 128, unset 2 | 164 | 55 |
| Lamarck | 435 | 0 | 0 | 372.32 | 28 | 28 | 0 | 0 | 407 | 0.000270122 | 0.00000560549 | 7.82813e-7 | dry-run 34, fallback-ineligible 190, follow 200, unset 11 | 0 | 0 |
| Ockham | 405 | 0 | 2 | 338.45 | 124 | 112 | 0 | 0 | 279 | 0.000316892 | 0.0000118954 | 0.00000107083 | dry-run 14, fallback-ineligible 106, follow 279, unset 6 | 0 | 12 |
| discovery | 246 | 0 | 0 | 205.04 | 13 | 11 | 8 | 91 | 0 | 0.0000145962 | 7.63593e-7 | 1.88458e-7 | dry-run 12, fallback-ineligible 113, follow 118, unset 3 | 134 | 2 |
| discoveryReplay | 174 | 0 | 0 | 29.40 | 31 | 24 | 53 | 15 | 1 | 0.000432312 | 0.000012409 | 0.0000191656 | dry-run 14, fallback-ineligible 55, follow 100, unset 5 | 74 | 7 |
| sampler | 741 | 18 | 4 | 1002.87 | 709 | 27 | 0 | 0 | 25 | 0.0000856447 | 0.00000266132 | 2.39017e-7 | dry-run 67, fallback-ineligible 558, follow 92, unset 24 | 2 | 682 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 324 | 0 | 2 | 63.12 |  |
| exchange | 269 | 0 | 1 | 93.31 |  |
| fx | 279 | 0 | 0 | 91.62 |  |
| industry | 285 | 0 | 0 | 182.45 |  |
| location | 309 | 1 | 1 | 200.39 |  |
| team | 853 | 2 | 4 | 993.02 | none 14, samples 819 |
| team-ID | 276 | 0 | 0 | 197.50 |  |
| team-backprop | 294 | 0 | 0 | 53.21 |  |
| team-discovery | 277 | 0 | 0 | 111.35 | island 1, no-candidate 3, none 173 |
| team-forests | 296 | 0 | 0 | 1.29 |  |
| team-lamarck | 276 | 4 | 1 | 217.64 |  |
| team-ockham | 280 | 0 | 0 | 1.20 |  |
| team-terminal | 293 | 0 | 0 | 18.10 | samples 243 |
