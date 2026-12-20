# Producer return (producer-return-v1)

Generated: 2026-12-20T20:51:24.000Z | GRQ version: 1.2.202 | Window: 28 days | Half-life: 7 days

Coverage: 15330 rows, 2026-11-27T16:56:36.000Z → 2026-12-20T20:03:46.000Z, 23.1 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 7.27 | 0.486639 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-20T20:03:46.000Z | 2931 | 0.03 | 0.99673 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 9 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 58 |
| Ockham | 1 | 10 | 6 |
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

Derived: derived from decayed return: 2 competing producers share 70 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 35 |
| sampler | 5 | 50 | 35 |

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
| Lamarck | 2 | 20 | 12 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 102 |
| Ockham | 1 | 10 | 15 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 6 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 22.969386574074075 days of ledger coverage, 17 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 23.08128472222222 days of ledger coverage, 17 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 23.124861111111112 days of ledger coverage, 17 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 9 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 10 | 0 | 4585.57 | 0 |

Follow share in the after-window: 1502 of 1641 producer runs (91.5%)

## elephant

Coverage: 1566 rows, 2026-11-27T17:45:00.000Z → 2026-12-20T17:00:55.000Z, 23.0 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 124 | 0 | 0 | 73.87 | 0 | 0 | 0 | 87 | 0 | 0 | 0 | dry-run 121, unset 3 | 37 | 0 |
| Forests | 315 | 1 | 1 | 275.88 | 103 | 0 | 0 | 208 | 0.00251746 | 0.0000145136 | 0.0000105625 | dry-run 303, unset 12 | 2 | 4 |
| IntelligentDesign | 103 | 0 | 1 | 236.90 | 61 | 0 | 0 | 0 | 0.000242288 | 3.57426e-7 | 8.4594e-7 | dry-run 98, unset 5 | 41 | 47 |
| Lamarck | 204 | 0 | 0 | 173.14 | 19 | 0 | 0 | 183 | 0.000110766 | 8.4766e-7 | 6.9493e-7 | dry-run 193, unset 11 | 2 | 1 |
| Ockham | 83 | 0 | 0 | 66.69 | 9 | 0 | 0 | 73 | 0.000019021 | 6.07672e-8 | 2.37851e-7 | dry-run 78, unset 5 | 1 | 1 |
| discovery | 100 | 0 | 0 | 83.36 | 0 | 0 | 33 | 0 | 0 | 0 | 0 | dry-run 90, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 101 | 99 | 0 | 12.39 |  |
| actualsValidation | 98 | 49 | 0 | 6.92 |  |
| fxDaily | 114 | 0 | 0 | 5.68 |  |
| quality | 102 | 13 | 1 | 87.35 | none 24 |
| snapshot | 109 | 0 | 0 | 25.95 | none 63, skipped 46 |
| validation | 113 | 0 | 1 | 584.43 |  |

## other

Coverage: 2541 rows, 2026-11-27T16:56:36.000Z → 2026-12-20T19:45:41.000Z, 23.1 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 62 | 0 | 0 | 94.03 | 17 | 0 | 0 | 0 | 0.000013837 | 0 | 1.25386e-7 | unset 62 | 45 | 12 |
| learn | 415 | 0 | 1 | 514.79 | 41 | 0 | 0 | 364 | 0 | 0 | 0 | unset 415 | 9 | 41 |
| sampler | 430 | 94 | 1 | 990.49 | 375 | 0 | 0 | 9 | 0 | 0 | 0 | unset 430 | 37 | 375 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 7 | 1 | 0 | 545.98 |  |
| easy | 705 | 9 | 0 | 1050.74 |  |
| industry | 70 | 0 | 0 | 44.17 |  |
| location | 53 | 0 | 0 | 34.28 |  |
| scorer | 736 | 585 | 1 | 542.12 |  |
| worldUncertaintyIndex | 63 | 0 | 0 | 0.28 |  |

## rocket

Coverage: 4176 rows, 2026-11-27T17:02:08.000Z → 2026-12-20T18:59:11.000Z, 23.1 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1036 | 0 | 1 | 1511.40 | 30 | 0 | 0 | 980 | 0 | 0 | 0 | dry-run 981, fallback-no-table 1, unset 54 | 24 | 30 |
| sampler | 2671 | 102 | 8 | 3409.48 | 2541 | 0 | 0 | 32 | 0 | 0 | 0 | dry-run 2484, fallback-no-table 2, unset 185 | 87 | 2541 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 469 | 3 | 1 | 548.81 | none 2, samples 450 |

## sloth

Coverage: 7047 rows, 2026-11-27T17:03:58.000Z → 2026-12-20T20:03:46.000Z, 23.1 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 189 | 0 | 0 | 104.29 | 0 | 0 | 0 | 154 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 64, unset 10 | 35 | 0 |
| Forests | 1558 | 0 | 1 | 1358.10 | 564 | 0 | 0 | 987 | 0.0134734 | 0.0000124489 | 0.0000107963 | dry-run 58, fallback-ineligible 467, follow 964, unset 69 | 6 | 29 |
| IntelligentDesign | 209 | 0 | 1 | 453.25 | 72 | 0 | 0 | 0 | 0.0000742467 | 2.0395e-7 | 1.739e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 73, unset 10 | 136 | 44 |
| Lamarck | 375 | 0 | 0 | 326.71 | 26 | 0 | 0 | 342 | 0.000229436 | 5.32877e-7 | 6.66942e-7 | dry-run 34, fallback-ineligible 190, follow 122, unset 29 | 7 | 0 |
| Ockham | 299 | 0 | 1 | 249.38 | 83 | 0 | 0 | 214 | 0.000265841 | 7.77495e-7 | 9.81744e-7 | dry-run 14, fallback-ineligible 106, follow 164, unset 15 | 1 | 4 |
| discovery | 211 | 0 | 0 | 175.64 | 0 | 0 | 71 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 71, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 738 | 18 | 4 | 1003.69 | 674 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 43, unset 70 | 34 | 674 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 248 | 0 | 0 | 49.08 |  |
| exchange | 212 | 0 | 1 | 67.29 |  |
| fx | 221 | 0 | 0 | 77.37 |  |
| industry | 228 | 0 | 0 | 145.40 |  |
| location | 255 | 1 | 1 | 165.35 |  |
| team | 689 | 2 | 2 | 802.28 | none 9, samples 649 |
| team-ID | 218 | 0 | 0 | 152.91 |  |
| team-backprop | 219 | 0 | 0 | 37.13 |  |
| team-discovery | 219 | 0 | 0 | 86.25 | none 110 |
| team-forests | 226 | 0 | 0 | 0.94 |  |
| team-lamarck | 211 | 4 | 0 | 165.02 |  |
| team-ockham | 207 | 0 | 0 | 0.85 |  |
| team-terminal | 235 | 0 | 0 | 14.81 | samples 196 |
