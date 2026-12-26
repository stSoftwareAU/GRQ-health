# Producer return (producer-return-v1)

Generated: 2026-12-26T23:48:20.000Z | GRQ version: 1.2.281 | Window: 28 days | Half-life: 7 days

Coverage: 19232 rows, 2026-11-28T23:48:53.000Z → 2026-12-26T22:49:01.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-28T23:48:53.000Z | 2026-12-13T14:17:31.000Z | 5539 | 13.40 | 0.265398 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 1.93 | 0.826428 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 1.13 | 0.893945 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-26T22:49:01.000Z | 490 | 0.04 | 0.995929 |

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
| Forests | 3 | 30 | 54 |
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
| Forests | 4 | 40 | 60 |
| Ockham | 1 | 10 | 10 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 55 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.704756944444444 days of ledger coverage, 23 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.950462962962963 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.958425925925926 days of ledger coverage, 23 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1850 rows, 2026-11-29T00:35:40.000Z → 2026-12-26T17:30:31.000Z, 27.7 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 150 | 0 | 0 | 92.14 | 0 | 0 | 0 | 0 | 100 | 0 | 0 | 0 | dry-run 150 | 50 | 0 |
| Forests | 363 | 11 | 0 | 314.80 | 123 | 119 | 0 | 0 | 229 | 0.00339072 | 0.0000754552 | 0.0000137632 | dry-run 362, unset 1 | 0 | 4 |
| IntelligentDesign | 129 | 0 | 1 | 296.10 | 74 | 18 | 0 | 0 | 0 | 0.000291692 | 0.00000529987 | 7.70257e-7 | dry-run 129 | 54 | 56 |
| Lamarck | 236 | 0 | 0 | 200.42 | 21 | 20 | 0 | 0 | 215 | 0.000157003 | 0.00000570156 | 9.66954e-7 | dry-run 233, unset 3 | 0 | 1 |
| Ockham | 104 | 0 | 1 | 84.40 | 19 | 18 | 0 | 0 | 84 | 0.000076192 | 0.0000472799 | 0.00000142019 | dry-run 103, unset 1 | 0 | 1 |
| discovery | 125 | 0 | 0 | 105.86 | 11 | 9 | 2 | 51 | 0 | 0.0000229386 | 5.92056e-7 | 4.5822e-7 | dry-run 124, unset 1 | 61 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 119 | 93 | 0 | 16.60 |  |
| actualsValidation | 114 | 47 | 0 | 8.78 |  |
| fxDaily | 132 | 0 | 0 | 7.10 |  |
| quality | 115 | 17 | 0 | 98.53 | none 28 |
| snapshot | 132 | 0 | 0 | 39.82 | none 69, samples 4, skipped 59 |
| validation | 131 | 0 | 1 | 700.13 |  |

## other

Coverage: 3278 rows, 2026-11-29T00:05:03.000Z → 2026-12-26T21:22:52.000Z, 27.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 74 | 1 | 0 | 113.80 | 20 | 6 | 0 | 0 | 0 | 0.0000177366 | 0.00000264086 | 1.43416e-7 | unset 74 | 53 | 14 |
| learn | 490 | 0 | 0 | 624.71 | 51 | 0 | 0 | 0 | 438 | 0 | 0 | 0 | unset 490 | 0 | 51 |
| sampler | 744 | 277 | 1 | 1258.82 | 516 | 120 | 0 | 0 | 12 | 0.000259172 | 0.00000225254 | 3.54403e-7 | unset 744 | 26 | 396 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 9 | 3 | 0 | 560.23 |  |
| easy | 859 | 9 | 0 | 1265.50 |  |
| industry | 83 | 8 | 0 | 47.54 |  |
| location | 66 | 13 | 0 | 34.40 |  |
| scorer | 880 | 577 | 2 | 651.74 |  |
| worldUncertaintyIndex | 73 | 0 | 0 | 0.39 |  |

## rocket

Coverage: 5111 rows, 2026-11-28T23:53:33.000Z → 2026-12-26T22:42:13.000Z, 28.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1300 | 0 | 4 | 1864.20 | 51 | 0 | 0 | 0 | 1235 | 0 | 0 | 0 | dry-run 1290, fallback-no-table 1, unset 9 | 8 | 51 |
| sampler | 3248 | 102 | 14 | 4095.77 | 3190 | 431 | 0 | 0 | 37 | 0.00111074 | 0.00000604358 | 4.90546e-7 | dry-run 3222, fallback-no-table 2, unset 24 | 4 | 2759 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 563 | 3 | 2 | 658.73 | none 3, samples 555 |

## sloth

Coverage: 8993 rows, 2026-11-28T23:48:53.000Z → 2026-12-26T22:49:01.000Z, 28.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 222 | 0 | 0 | 120.23 | 0 | 0 | 0 | 0 | 184 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 106, unset 1 | 38 | 0 |
| Forests | 2179 | 186 | 5 | 1754.78 | 741 | 706 | 0 | 0 | 1251 | 0.0290242 | 0.0000724587 | 0.0000206177 | dry-run 58, fallback-ineligible 467, follow 1645, unset 9 | 0 | 35 |
| IntelligentDesign | 258 | 0 | 1 | 557.48 | 92 | 37 | 0 | 0 | 0 | 0.000107834 | 0.00000128729 | 2.48519e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 131, unset 1 | 165 | 55 |
| Lamarck | 434 | 0 | 0 | 368.54 | 28 | 28 | 0 | 0 | 406 | 0.000270122 | 0.00000423786 | 7.83728e-7 | dry-run 34, fallback-ineligible 190, follow 204, unset 6 | 0 | 0 |
| Ockham | 408 | 0 | 2 | 341.18 | 126 | 114 | 0 | 0 | 280 | 0.000443677 | 0.0000201354 | 0.00000169172 | dry-run 14, fallback-ineligible 106, follow 284, unset 4 | 0 | 12 |
| discovery | 244 | 0 | 0 | 202.83 | 13 | 11 | 8 | 91 | 0 | 0.0000145962 | 7.63593e-7 | 1.90933e-7 | dry-run 12, fallback-ineligible 113, follow 118, unset 1 | 132 | 2 |
| discoveryReplay | 190 | 0 | 0 | 30.64 | 34 | 27 | 68 | 15 | 1 | 0.000448193 | 0.0000122779 | 0.0000186616 | dry-run 14, fallback-ineligible 55, follow 118, unset 3 | 72 | 7 |
| sampler | 729 | 18 | 4 | 986.05 | 697 | 28 | 0 | 0 | 25 | 0.0000856447 | 0.00000241788 | 2.43637e-7 | dry-run 67, fallback-ineligible 558, follow 93, unset 11 | 2 | 669 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 323 | 0 | 2 | 62.89 |  |
| exchange | 268 | 0 | 1 | 93.58 |  |
| fx | 278 | 0 | 0 | 90.95 |  |
| industry | 287 | 0 | 0 | 183.80 |  |
| location | 310 | 1 | 1 | 201.02 |  |
| team | 851 | 2 | 4 | 990.69 | none 14, samples 817 |
| team-ID | 280 | 0 | 0 | 200.54 |  |
| team-backprop | 294 | 0 | 0 | 53.45 |  |
| team-discovery | 279 | 0 | 0 | 112.42 | island 1, no-candidate 3, none 177 |
| team-forests | 298 | 0 | 0 | 1.30 |  |
| team-lamarck | 277 | 4 | 1 | 218.42 |  |
| team-ockham | 287 | 0 | 0 | 1.23 |  |
| team-terminal | 297 | 0 | 0 | 18.39 | samples 246 |
