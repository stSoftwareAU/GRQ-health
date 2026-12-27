# Producer return (producer-return-v1)

Generated: 2026-12-27T05:54:48.000Z | GRQ version: 1.2.286 | Window: 28 days | Half-life: 7 days

Coverage: 19218 rows, 2026-11-29T05:55:18.000Z → 2026-12-27T04:41:04.000Z, 27.9 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-29T05:55:18.000Z | 2026-12-13T14:17:31.000Z | 5439 | 13.65 | 0.258793 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 2.18 | 0.805862 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 1.39 | 0.871699 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-27T04:41:04.000Z | 580 | 0.05 | 0.994943 |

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
| Forests | 3 | 30 | 53 |
| Ockham | 1 | 10 | 11 |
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
| Forests | 4 | 40 | 61 |
| Ockham | 1 | 10 | 10 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 54 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.81716435185185 days of ledger coverage, 24 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.932002314814813 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.819537037037037 days of ledger coverage, 24 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1860 rows, 2026-11-29T06:17:58.000Z → 2026-12-27T01:54:41.000Z, 27.8 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 150 | 0 | 0 | 92.38 | 0 | 0 | 0 | 0 | 99 | 0 | 0 | 0 | dry-run 150 | 51 | 0 |
| Forests | 369 | 11 | 0 | 321.36 | 128 | 124 | 0 | 0 | 230 | 0.00353843 | 0.0000488061 | 0.0000141384 | dry-run 369 | 0 | 4 |
| IntelligentDesign | 129 | 0 | 1 | 296.10 | 74 | 18 | 0 | 0 | 0 | 0.000291692 | 0.00000529987 | 7.75136e-7 | dry-run 129 | 54 | 56 |
| Lamarck | 235 | 0 | 0 | 200.12 | 22 | 21 | 0 | 0 | 213 | 0.00015888 | 0.00000431243 | 9.73744e-7 | dry-run 235 | 0 | 1 |
| Ockham | 105 | 0 | 1 | 85.63 | 20 | 19 | 0 | 0 | 84 | 0.0000990444 | 0.0000231796 | 0.00000195701 | dry-run 105 | 0 | 1 |
| discovery | 126 | 0 | 0 | 107.70 | 12 | 10 | 3 | 51 | 0 | 0.000024955 | 6.1917e-7 | 4.74624e-7 | dry-run 126 | 60 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 119 | 92 | 0 | 16.53 |  |
| actualsValidation | 114 | 46 | 0 | 8.80 |  |
| fxDaily | 133 | 0 | 0 | 7.12 |  |
| quality | 116 | 18 | 0 | 101.43 | none 28 |
| snapshot | 134 | 0 | 0 | 42.00 | no-candidate 2, none 69, samples 4, skipped 59 |
| validation | 130 | 0 | 1 | 696.99 |  |

## other

Coverage: 3275 rows, 2026-11-29T06:01:20.000Z → 2026-12-27T04:41:04.000Z, 27.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 74 | 1 | 0 | 114.14 | 21 | 6 | 0 | 0 | 0 | 0.0000177366 | 0.0000013208 | 1.41881e-7 | unset 74 | 52 | 15 |
| learn | 486 | 0 | 0 | 619.84 | 51 | 0 | 0 | 0 | 434 | 0 | 0 | 0 | unset 486 | 0 | 51 |
| sampler | 742 | 277 | 1 | 1255.90 | 513 | 125 | 0 | 0 | 12 | 0.000267152 | 0.00000197241 | 3.65549e-7 | unset 742 | 27 | 388 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 9 | 3 | 0 | 560.23 |  |
| easy | 863 | 9 | 0 | 1271.07 |  |
| industry | 82 | 8 | 0 | 47.05 |  |
| location | 67 | 13 | 0 | 35.05 |  |
| scorer | 878 | 569 | 1 | 653.83 |  |
| worldUncertaintyIndex | 74 | 0 | 0 | 0.42 |  |

## rocket

Coverage: 5116 rows, 2026-11-29T05:55:18.000Z → 2026-12-27T04:17:23.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1303 | 0 | 4 | 1862.43 | 52 | 0 | 0 | 0 | 1237 | 0 | 0 | 0 | dry-run 1302, fallback-no-table 1 | 8 | 52 |
| sampler | 3248 | 102 | 12 | 4092.74 | 3193 | 462 | 0 | 0 | 36 | 0.00144638 | 0.00000669962 | 6.46997e-7 | dry-run 3246, fallback-no-table 2 | 4 | 2731 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 565 | 3 | 2 | 661.69 | none 3, samples 557 |

## sloth

Coverage: 8967 rows, 2026-11-29T05:57:39.000Z → 2026-12-27T01:37:47.000Z, 27.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 221 | 0 | 0 | 119.38 | 0 | 0 | 0 | 0 | 183 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 106 | 38 | 0 |
| Forests | 2178 | 186 | 5 | 1753.38 | 746 | 711 | 0 | 0 | 1245 | 0.0293129 | 0.0000668465 | 0.0000208491 | dry-run 54, fallback-ineligible 467, follow 1657 | 0 | 35 |
| IntelligentDesign | 257 | 0 | 1 | 554.14 | 90 | 36 | 0 | 0 | 0 | 0.000106919 | 0.00000117451 | 2.48872e-7 | dry-run 12, fallback-ineligible 112, fallback-no-table 1, follow 132 | 166 | 54 |
| Lamarck | 428 | 0 | 0 | 363.25 | 28 | 28 | 0 | 0 | 400 | 0.000270122 | 0.00000400963 | 7.93557e-7 | dry-run 33, fallback-ineligible 190, follow 205 | 0 | 0 |
| Ockham | 402 | 0 | 2 | 335.84 | 122 | 110 | 0 | 0 | 278 | 0.000420132 | 0.0000201354 | 0.00000169402 | dry-run 12, fallback-ineligible 106, follow 284 | 0 | 12 |
| discovery | 245 | 0 | 0 | 204.48 | 14 | 12 | 8 | 91 | 0 | 0.0000166371 | 7.60903e-7 | 2.14315e-7 | dry-run 12, fallback-ineligible 113, follow 120 | 132 | 2 |
| discoveryReplay | 192 | 0 | 0 | 30.78 | 34 | 27 | 73 | 15 | 1 | 0.000448193 | 0.0000116635 | 0.0000182891 | dry-run 14, fallback-ineligible 55, follow 123 | 69 | 7 |
| sampler | 719 | 18 | 3 | 972.75 | 688 | 30 | 0 | 0 | 25 | 0.0000856447 | 0.00000201274 | 2.46741e-7 | dry-run 66, fallback-ineligible 558, follow 95 | 2 | 658 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 322 | 0 | 2 | 62.69 |  |
| exchange | 267 | 0 | 0 | 93.57 |  |
| fx | 280 | 0 | 0 | 91.48 |  |
| industry | 288 | 0 | 0 | 184.45 |  |
| location | 310 | 1 | 1 | 201.01 |  |
| team | 852 | 2 | 4 | 992.42 | none 15, samples 817 |
| team-ID | 280 | 0 | 0 | 200.54 |  |
| team-backprop | 291 | 0 | 0 | 53.04 |  |
| team-discovery | 277 | 0 | 0 | 111.98 | island 1, no-candidate 3, none 179 |
| team-forests | 297 | 0 | 0 | 1.30 |  |
| team-lamarck | 274 | 4 | 1 | 216.80 |  |
| team-ockham | 289 | 0 | 0 | 1.24 |  |
| team-terminal | 298 | 0 | 0 | 18.62 | samples 248 |
