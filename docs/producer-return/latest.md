# Producer return (producer-return-v1)

Generated: 2026-12-21T03:15:19.000Z | GRQ version: 1.2.202 | Window: 28 days | Half-life: 7 days

Coverage: 15465 rows, 2026-11-27T16:56:36.000Z → 2026-12-21T01:45:07.000Z, 23.4 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 7.54 | 0.47396 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-21T01:17:19.000Z | 3021 | 0.08 | 0.991919 |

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
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 59 |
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
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 12 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 101 |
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

Follow: eligible: 23.11170138888889 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 23.332233796296297 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 23.327430555555555 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 10 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 11 | 0 | 4709.1 | 0 |

Follow share in the after-window: 1541 of 1680 producer runs (91.7%)

## elephant

Coverage: 1573 rows, 2026-11-27T17:45:00.000Z → 2026-12-20T20:25:51.000Z, 23.1 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 124 | 0 | 0 | 73.87 | 0 | 0 | 0 | 87 | 0 | 0 | 0 | dry-run 121, unset 3 | 37 | 0 |
| Forests | 316 | 1 | 1 | 276.71 | 103 | 0 | 0 | 209 | 0.00251746 | 0.0000143886 | 0.0000105586 | dry-run 304, unset 12 | 2 | 4 |
| IntelligentDesign | 104 | 0 | 1 | 239.95 | 61 | 0 | 0 | 0 | 0.000242288 | 3.44634e-7 | 8.24489e-7 | dry-run 99, unset 5 | 42 | 47 |
| Lamarck | 205 | 0 | 0 | 173.94 | 19 | 0 | 0 | 184 | 0.000110766 | 8.36373e-7 | 6.91745e-7 | dry-run 194, unset 11 | 2 | 1 |
| Ockham | 83 | 0 | 0 | 66.69 | 9 | 0 | 0 | 73 | 0.000019021 | 6.07672e-8 | 2.36274e-7 | dry-run 78, unset 5 | 1 | 1 |
| discovery | 101 | 0 | 0 | 83.54 | 0 | 0 | 34 | 0 | 0 | 0 | 0 | dry-run 91, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 101 | 99 | 0 | 12.39 |  |
| actualsValidation | 98 | 49 | 0 | 6.92 |  |
| fxDaily | 114 | 0 | 0 | 5.68 |  |
| quality | 103 | 13 | 1 | 87.36 | none 24 |
| snapshot | 110 | 0 | 0 | 26.11 | none 63, skipped 47 |
| validation | 114 | 0 | 1 | 589.63 |  |

## other

Coverage: 2556 rows, 2026-11-27T16:56:36.000Z → 2026-12-21T01:45:07.000Z, 23.4 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 62 | 0 | 0 | 94.03 | 17 | 0 | 0 | 0 | 0.000013837 | 0 | 1.24601e-7 | unset 62 | 45 | 12 |
| learn | 422 | 0 | 1 | 522.77 | 42 | 0 | 0 | 370 | 0 | 0 | 0 | unset 422 | 9 | 42 |
| sampler | 432 | 94 | 1 | 1016.69 | 376 | 0 | 0 | 10 | 0 | 0 | 0 | unset 432 | 37 | 376 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 7 | 1 | 0 | 545.98 |  |
| easy | 711 | 9 | 0 | 1059.23 |  |
| industry | 70 | 0 | 0 | 44.17 |  |
| location | 53 | 0 | 0 | 34.28 |  |
| scorer | 736 | 585 | 1 | 542.12 |  |
| worldUncertaintyIndex | 63 | 0 | 0 | 0.28 |  |

## rocket

Coverage: 4214 rows, 2026-11-27T17:02:08.000Z → 2026-12-21T01:00:33.000Z, 23.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1050 | 0 | 1 | 1532.13 | 30 | 0 | 0 | 994 | 0 | 0 | 0 | dry-run 995, fallback-no-table 1, unset 54 | 24 | 30 |
| sampler | 2695 | 102 | 8 | 3439.16 | 2565 | 0 | 0 | 32 | 0 | 0 | 0 | dry-run 2508, fallback-no-table 2, unset 185 | 87 | 2565 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 469 | 3 | 1 | 548.81 | none 2, samples 450 |

## sloth

Coverage: 7122 rows, 2026-11-27T17:03:58.000Z → 2026-12-21T00:55:28.000Z, 23.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 189 | 0 | 0 | 104.29 | 0 | 0 | 0 | 154 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 64, unset 10 | 35 | 0 |
| Forests | 1586 | 0 | 1 | 1382.00 | 584 | 0 | 0 | 995 | 0.0135931 | 0.0000121985 | 0.0000106856 | dry-run 58, fallback-ineligible 467, follow 992, unset 69 | 6 | 33 |
| IntelligentDesign | 210 | 0 | 1 | 455.45 | 72 | 0 | 0 | 0 | 0.0000742467 | 2.0071e-7 | 1.72878e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 74, unset 10 | 137 | 44 |
| Lamarck | 378 | 0 | 0 | 329.23 | 26 | 0 | 0 | 345 | 0.000229436 | 5.1698e-7 | 6.57418e-7 | dry-run 34, fallback-ineligible 190, follow 125, unset 29 | 7 | 0 |
| Ockham | 302 | 0 | 1 | 251.94 | 85 | 0 | 0 | 215 | 0.00027916 | 8.88399e-7 | 0.00000104151 | dry-run 14, fallback-ineligible 106, follow 167, unset 15 | 1 | 4 |
| discovery | 213 | 0 | 0 | 176.07 | 0 | 0 | 73 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 73, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 740 | 18 | 4 | 1006.12 | 676 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 45, unset 70 | 34 | 676 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 250 | 0 | 0 | 49.39 |  |
| exchange | 214 | 0 | 1 | 68.36 |  |
| fx | 221 | 0 | 0 | 77.37 |  |
| industry | 232 | 0 | 0 | 147.83 |  |
| location | 260 | 1 | 1 | 168.59 |  |
| team | 690 | 2 | 2 | 803.38 | none 9, samples 650 |
| team-ID | 221 | 0 | 0 | 155.11 |  |
| team-backprop | 220 | 0 | 0 | 37.46 |  |
| team-discovery | 222 | 0 | 0 | 87.76 | none 113 |
| team-forests | 230 | 0 | 0 | 0.95 |  |
| team-lamarck | 216 | 4 | 0 | 169.07 |  |
| team-ockham | 211 | 0 | 0 | 0.87 |  |
| team-terminal | 237 | 0 | 0 | 14.88 | samples 197 |
