# Producer return (producer-return-v1)

Generated: 2027-01-01T18:57:10.000Z | GRQ version: 1.2.338 | Window: 28 days | Half-life: 7 days

Coverage: 19941 rows, 2026-12-04T18:57:12.000Z → 2027-01-01T17:18:29.000Z, 27.9 days, hosts: GRQ-10, GRQ-11, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-04T18:57:54.000Z | 2026-12-13T14:17:31.000Z | 3326 | 19.19 | 0.149474 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 7.72 | 0.465452 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 6.93 | 0.503478 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2027-01-01T17:18:29.000Z | 3261 | 0.07 | 0.993237 |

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
| Forests | 3 | 30 | 46 |
| Ockham | 1 | 10 | 17 |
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
| sampler | 5 | 50 | 10 |
| discovery | 1 | 10 | 8 |
| team | 1 | 10 | 10 |
| team-ID | 1 | 10 | 10 |
| team-discovery | 1 | 10 | 10 |
| team-terminal | 1 | 10 | 10 |
| team-lamarck | 1 | 10 | 10 |
| team-backprop | 1 | 10 | 10 |
| team-forests | 1 | 10 | 10 |
| team-ockham | 1 | 10 | 10 |
| IntelligentDesign | 1 | 10 | 9 |
| Lamarck | 2 | 20 | 14 |
| Backprop | 1 | 10 | 8 |
| Forests | 4 | 40 | 64 |
| Ockham | 1 | 10 | 17 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 30 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.909664351851852 days of ledger coverage, 29 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.92972222222222 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.906041666666667 days of ledger coverage, 29 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1741 rows, 2026-12-04T18:57:54.000Z → 2027-01-01T16:47:49.000Z, 27.9 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 136 | 0 | 0 | 85.66 | 0 | 0 | 0 | 0 | 85 | 0 | 0 | 0 | dry-run 136 | 51 | 0 |
| Forests | 347 | 11 | 0 | 312.02 | 138 | 131 | 0 | 0 | 198 | 0.00354991 | 0.0000196726 | 0.000015136 | dry-run 347 | 0 | 7 |
| IntelligentDesign | 123 | 0 | 1 | 277.27 | 73 | 21 | 0 | 0 | 0 | 0.000327868 | 0.00000276432 | 0.00000119506 | dry-run 123 | 49 | 52 |
| Lamarck | 216 | 0 | 0 | 187.37 | 24 | 24 | 0 | 0 | 192 | 0.000245185 | 0.00000334941 | 0.00000195426 | dry-run 216 | 0 | 0 |
| Ockham | 107 | 0 | 1 | 89.69 | 30 | 29 | 0 | 0 | 76 | 0.000217018 | 0.00000811867 | 0.00000449068 | dry-run 107 | 0 | 1 |
| discovery | 116 | 1 | 0 | 101.36 | 12 | 10 | 6 | 53 | 0 | 0.000024955 | 2.13369e-7 | 3.03111e-7 | dry-run 116 | 44 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 105 | 61 | 0 | 17.13 |  |
| actualsValidation | 103 | 19 | 0 | 8.87 |  |
| fxDaily | 132 | 0 | 0 | 7.13 |  |
| quality | 99 | 30 | 0 | 107.99 | none 23 |
| snapshot | 129 | 1 | 0 | 50.24 | no-candidate 7, none 55, samples 6, skipped 60 |
| validation | 128 | 0 | 1 | 735.76 |  |

## other

Coverage: 3354 rows, 2026-12-04T19:13:39.000Z → 2027-01-01T16:06:48.000Z, 27.9 days, hosts: GRQ-11, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 54 | 1 | 0 | 85.31 | 16 | 4 | 0 | 0 | 0 | 0.0000302105 | 0.0000016912 | 7.52404e-7 | unset 54 | 37 | 12 |
| learn | 480 | 5 | 0 | 619.53 | 48 | 0 | 0 | 0 | 426 | 0 | 0 | 0 | unset 480 | 0 | 48 |
| sampler | 841 | 257 | 1 | 1326.03 | 589 | 309 | 0 | 0 | 10 | 0.00130214 | 0.00000277451 | 0.00000168019 | unset 841 | 33 | 280 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 11 | 4 | 1 | 615.77 |  |
| easy | 912 | 54 | 0 | 1270.67 |  |
| industry | 66 | 11 | 0 | 35.58 |  |
| location | 59 | 13 | 0 | 29.90 |  |
| scorer | 871 | 408 | 1 | 648.52 |  |
| worldUncertaintyIndex | 60 | 0 | 0 | 0.47 |  |

## rocket

Coverage: 5335 rows, 2026-12-04T18:59:41.000Z → 2027-01-01T17:18:29.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1385 | 40 | 3 | 1838.29 | 74 | 0 | 0 | 0 | 1260 | 0 | 0 | 0 | dry-run 1384, fallback-no-table 1 | 6 | 74 |
| sampler | 3349 | 143 | 10 | 4120.50 | 3246 | 1074 | 0 | 0 | 27 | 0.00435968 | 0.0000040189 | 0.00000205619 | dry-run 3348, fallback-no-table 1 | 4 | 2172 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 601 | 58 | 1 | 659.05 | none 6, samples 536 |

## sloth

Coverage: 9511 rows, 2026-12-04T18:57:12.000Z → 2027-01-01T16:41:54.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 217 | 0 | 0 | 116.61 | 2 | 2 | 0 | 0 | 180 | 0.0000320226 | 0.00000100896 | 5.41261e-7 | fallback-ineligible 65, follow 152 | 35 | 0 |
| Forests | 2357 | 186 | 5 | 1919.76 | 989 | 938 | 0 | 0 | 1181 | 0.0335352 | 0.0000267297 | 0.0000216231 | fallback-ineligible 297, follow 2060 | 0 | 51 |
| IntelligentDesign | 270 | 2 | 0 | 533.20 | 107 | 50 | 0 | 0 | 0 | 0.000263338 | 0.00000188513 | 9.29658e-7 | fallback-ineligible 73, fallback-no-table 1, follow 196 | 161 | 57 |
| Lamarck | 410 | 0 | 0 | 344.29 | 59 | 59 | 0 | 0 | 351 | 0.000587272 | 0.0000054933 | 0.00000306624 | fallback-ineligible 117, follow 293 | 0 | 0 |
| Ockham | 453 | 0 | 1 | 380.19 | 153 | 142 | 0 | 0 | 299 | 0.000949729 | 0.00000816816 | 0.00000425835 | fallback-ineligible 73, follow 380 | 0 | 11 |
| discovery | 231 | 2 | 0 | 200.36 | 28 | 26 | 18 | 91 | 0 | 0.0000895666 | 0.00000108316 | 8.02631e-7 | fallback-ineligible 63, follow 168 | 92 | 2 |
| discoveryReplay | 424 | 11 | 0 | 54.34 | 69 | 59 | 316 | 15 | 1 | 0.000585939 | 0.00000613445 | 0.00000903832 | fallback-ineligible 12, follow 412 | 12 | 10 |
| sampler | 512 | 21 | 1 | 691.75 | 496 | 79 | 0 | 0 | 9 | 0.000331059 | 0.00000353453 | 0.00000150745 | fallback-ineligible 357, follow 155 | 2 | 417 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 354 | 0 | 2 | 73.06 |  |
| exchange | 290 | 0 | 0 | 110.80 |  |
| fx | 298 | 2 | 0 | 92.99 |  |
| industry | 329 | 2 | 0 | 210.27 |  |
| location | 343 | 8 | 1 | 219.76 |  |
| team | 894 | 57 | 2 | 988.71 | none 16, samples 798 |
| team-ID | 294 | 4 | 0 | 210.04 |  |
| team-backprop | 329 | 0 | 0 | 62.99 |  |
| team-discovery | 284 | 2 | 1 | 117.03 | island 2, no-candidate 7, none 241 |
| team-forests | 308 | 0 | 0 | 1.38 |  |
| team-lamarck | 285 | 8 | 1 | 227.93 |  |
| team-ockham | 317 | 0 | 0 | 1.42 |  |
| team-terminal | 312 | 1 | 0 | 21.07 | samples 261 |
