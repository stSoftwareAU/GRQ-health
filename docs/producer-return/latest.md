# Producer return (producer-return-v1)

Generated: 2026-12-25T16:16:04.000Z | GRQ version: 1.2.261 | Window: 28 days | Half-life: 7 days

Coverage: 19011 rows, 2026-11-27T16:56:36.000Z → 2026-12-25T15:27:36.000Z, 27.9 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 12.08 | 0.302279 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 0.61 | 0.941273 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T13:59:39.000Z | 226 | 0.09 | 0.990663 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 7 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 57 |
| Ockham | 1 | 10 | 7 |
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
| sampler | 5 | 50 | 6 |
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
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 48 |
| Ockham | 1 | 10 | 8 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 72 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.524791666666665 days of ledger coverage, 22 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.8728125 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.933078703703703 days of ledger coverage, 22 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1829 rows, 2026-11-27T17:45:00.000Z → 2026-12-25T06:20:42.000Z, 27.5 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 144 | 0 | 0 | 87.31 | 0 | 0 | 0 | 0 | 97 | 0 | 0 | 0 | dry-run 141, unset 3 | 47 | 0 |
| Forests | 362 | 8 | 1 | 311.98 | 118 | 113 | 0 | 0 | 233 | 0.00265181 | 0 | 0.00000993285 | dry-run 350, unset 12 | 2 | 5 |
| IntelligentDesign | 125 | 0 | 1 | 292.48 | 66 | 14 | 0 | 0 | 0 | 0.000242288 | 0 | 5.22617e-7 | dry-run 120, unset 5 | 58 | 52 |
| Lamarck | 234 | 0 | 0 | 198.43 | 20 | 19 | 0 | 0 | 212 | 0.000112575 | n/a | 5.90766e-7 | dry-run 223, unset 11 | 2 | 1 |
| Ockham | 107 | 0 | 1 | 86.83 | 19 | 18 | 0 | 0 | 86 | 0.0000401172 | 0 | 5.25812e-7 | dry-run 102, unset 5 | 1 | 1 |
| discovery | 126 | 0 | 0 | 104.95 | 6 | 5 | 1 | 51 | 0 | 0.0000178774 | n/a | 4.45154e-7 | dry-run 116, unset 10 | 68 | 1 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 118 | 99 | 0 | 16.22 |  |
| actualsValidation | 114 | 49 | 0 | 8.76 |  |
| fxDaily | 125 | 0 | 0 | 6.69 |  |
| quality | 118 | 19 | 1 | 116.38 | none 28 |
| snapshot | 124 | 0 | 0 | 32.01 | none 63, samples 2, skipped 59 |
| validation | 132 | 0 | 2 | 702.82 |  |

## other

Coverage: 3267 rows, 2026-11-27T16:56:36.000Z → 2026-12-25T13:20:07.000Z, 27.8 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 76 | 1 | 0 | 116.30 | 19 | 5 | 0 | 0 | 0 | 0.000013837 | 0 | 7.03337e-8 | unset 76 | 56 | 14 |
| learn | 485 | 0 | 1 | 622.40 | 45 | 0 | 0 | 0 | 430 | 0 | 0 | 0 | unset 485 | 9 | 45 |
| sampler | 722 | 277 | 1 | 1234.76 | 477 | 72 | 0 | 0 | 12 | 0.0000614913 | 0.00000259946 | 8.63057e-8 | unset 722 | 43 | 405 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 10 | 3 | 0 | 656.08 |  |
| easy | 856 | 9 | 0 | 1264.41 |  |
| industry | 86 | 8 | 0 | 49.26 |  |
| location | 70 | 13 | 0 | 36.98 |  |
| scorer | 879 | 614 | 2 | 649.15 |  |
| worldUncertaintyIndex | 83 | 0 | 0 | 0.42 |  |

## rocket

Coverage: 5084 rows, 2026-11-27T17:02:08.000Z → 2026-12-25T13:58:59.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1274 | 0 | 4 | 1843.26 | 39 | 0 | 0 | 0 | 1201 | 0 | 0 | 0 | dry-run 1219, fallback-no-table 1, unset 54 | 28 | 39 |
| sampler | 3249 | 102 | 14 | 4113.43 | 3107 | 305 | 0 | 0 | 38 | 0.00008222 | 7.5565e-7 | 3.37719e-8 | dry-run 3062, fallback-no-table 2, unset 185 | 87 | 2802 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 561 | 3 | 2 | 656.41 | none 3, samples 540 |

## sloth

Coverage: 8831 rows, 2026-11-27T17:03:58.000Z → 2026-12-25T15:27:36.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 220 | 0 | 0 | 119.67 | 0 | 0 | 0 | 0 | 182 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 95, unset 10 | 38 | 0 |
| Forests | 2142 | 167 | 5 | 1737.04 | 713 | 678 | 0 | 0 | 1255 | 0.0242478 | 0.00041052 | 0.0000167041 | dry-run 58, fallback-ineligible 467, follow 1548, unset 69 | 6 | 35 |
| IntelligentDesign | 253 | 0 | 1 | 550.89 | 87 | 36 | 0 | 0 | 0 | 0.0000912625 | 0 | 1.7791e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 117, unset 10 | 165 | 51 |
| Lamarck | 436 | 0 | 0 | 377.06 | 27 | 27 | 0 | 0 | 402 | 0.000231822 | 0 | 5.00241e-7 | dry-run 34, fallback-ineligible 190, follow 183, unset 29 | 7 | 0 |
| Ockham | 402 | 0 | 2 | 336.65 | 124 | 112 | 0 | 0 | 275 | 0.000344513 | 0 | 9.21997e-7 | dry-run 14, fallback-ineligible 106, follow 267, unset 15 | 1 | 12 |
| discovery | 250 | 0 | 0 | 207.35 | 9 | 7 | 6 | 90 | 0 | 0.00000693596 | 0 | 9.61555e-8 | dry-run 12, fallback-ineligible 113, follow 110, unset 15 | 145 | 2 |
| discoveryReplay | 104 | 0 | 0 | 19.76 | 15 | 8 | 7 | 2 | 1 | 0.000323259 | 0.0000412116 | 0.0000259743 | dry-run 14, fallback-ineligible 55, follow 25, unset 10 | 79 | 7 |
| sampler | 774 | 18 | 4 | 1048.37 | 710 | 16 | 0 | 0 | 25 | 0.00000689766 | 0 | 1.73997e-8 | dry-run 67, fallback-ineligible 558, follow 79, unset 70 | 34 | 694 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 317 | 0 | 2 | 61.79 |  |
| exchange | 265 | 0 | 1 | 90.61 |  |
| fx | 274 | 0 | 0 | 91.75 |  |
| industry | 286 | 0 | 0 | 182.55 |  |
| location | 311 | 1 | 1 | 201.68 |  |
| team | 838 | 2 | 4 | 976.86 | none 15, samples 788 |
| team-ID | 274 | 0 | 0 | 194.01 |  |
| team-backprop | 286 | 0 | 0 | 51.64 |  |
| team-discovery | 270 | 0 | 0 | 107.74 | none 161 |
| team-forests | 295 | 0 | 0 | 1.26 |  |
| team-lamarck | 269 | 4 | 1 | 212.06 |  |
| team-ockham | 280 | 0 | 0 | 1.20 |  |
| team-terminal | 285 | 0 | 0 | 17.81 | samples 236 |
