# Producer return (producer-return-v1)

Generated: 2026-12-17T03:11:26.000Z | GRQ version: 1.2.188 | Window: 28 days | Half-life: 7 days

Coverage: 12691 rows, 2026-11-27T16:56:36.000Z → 2026-12-17T02:17:03.000Z, 19.4 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 3.54 | 0.70449 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-17T02:17:03.000Z | 1348 | 0.04 | 0.996267 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 10 |
| Lamarck | 2 | 20 | 7 |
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
| Lamarck | 2 | 20 | 13 |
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

Follow: eligible: 19.09403935185185 days of ledger coverage, 14 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 19.377858796296298 days of ledger coverage, 14 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 19.384085648148147 days of ledger coverage, 14 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 6 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 7 | 0 | 2794.17 | 0 |

Follow share in the after-window: 837 of 975 producer runs (85.8%)

## elephant

Coverage: 1294 rows, 2026-11-27T17:45:00.000Z → 2026-12-16T20:00:25.000Z, 19.1 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 106 | 0 | 0 | 62.96 | 0 | 0 | 0 | 73 | 0 | 0 | 0 | dry-run 103, unset 3 | 33 | 0 |
| Forests | 254 | 1 | 1 | 222.40 | 72 | 0 | 0 | 178 | 0.00200747 | 0.0000209775 | 0.00000989535 | dry-run 242, unset 12 | 2 | 2 |
| IntelligentDesign | 82 | 0 | 0 | 189.95 | 45 | 0 | 0 | 0 | 0.000212875 | 0 | 0.00000104051 | dry-run 77, unset 5 | 37 | 35 |
| Lamarck | 165 | 0 | 0 | 140.53 | 15 | 0 | 0 | 148 | 0.0000601852 | 0 | 3.96633e-7 | dry-run 154, unset 11 | 2 | 1 |
| Ockham | 70 | 0 | 0 | 55.76 | 6 | 0 | 0 | 63 | 0.0000181708 | 3.02215e-8 | 3.13121e-7 | dry-run 65, unset 5 | 1 | 1 |
| discovery | 84 | 0 | 0 | 79.55 | 0 | 0 | 17 | 0 | 0 | 0 | 0 | dry-run 74, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 84 | 84 | 0 | 9.96 |  |
| actualsValidation | 88 | 49 | 0 | 5.71 |  |
| fxDaily | 90 | 0 | 0 | 4.69 |  |
| quality | 89 | 13 | 1 | 77.15 | none 19 |
| snapshot | 88 | 0 | 0 | 20.92 | none 63, skipped 25 |
| validation | 94 | 0 | 1 | 482.82 |  |

## other

Coverage: 2144 rows, 2026-11-27T16:56:36.000Z → 2026-12-17T01:55:33.000Z, 19.4 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 53 | 0 | 0 | 82.30 | 14 | 0 | 0 | 0 | 0.000013837 | 0 | 1.64932e-7 | unset 53 | 39 | 9 |
| learn | 353 | 0 | 1 | 433.70 | 34 | 0 | 0 | 309 | 0 | 0 | 0 | unset 353 | 9 | 34 |
| sampler | 370 | 87 | 1 | 837.24 | 322 | 0 | 0 | 8 | 0 | 0 | 0 | unset 370 | 32 | 322 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 5 | 1 | 0 | 437.31 |  |
| easy | 585 | 9 | 0 | 877.46 |  |
| industry | 64 | 0 | 0 | 40.49 |  |
| location | 45 | 0 | 0 | 29.09 |  |
| scorer | 614 | 568 | 1 | 453.54 |  |
| worldUncertaintyIndex | 55 | 0 | 0 | 0.24 |  |

## rocket

Coverage: 3478 rows, 2026-11-27T17:02:08.000Z → 2026-12-17T02:06:15.000Z, 19.4 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 860 | 0 | 1 | 1258.03 | 27 | 0 | 0 | 807 | 0 | 0 | 0 | dry-run 805, fallback-no-table 1, unset 54 | 24 | 27 |
| sampler | 2226 | 102 | 7 | 2856.77 | 2103 | 0 | 0 | 27 | 0 | 0 | 0 | dry-run 2039, fallback-no-table 2, unset 185 | 86 | 2103 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 392 | 3 | 1 | 459.16 | none 2, samples 373 |

## sloth

Coverage: 5775 rows, 2026-11-27T17:03:58.000Z → 2026-12-17T02:17:03.000Z, 19.4 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 152 | 0 | 0 | 83.44 | 0 | 0 | 0 | 122 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 27, unset 10 | 30 | 0 |
| Forests | 1125 | 0 | 0 | 989.56 | 350 | 0 | 0 | 769 | 0.00998855 | 0.0000159216 | 0.0000107778 | dry-run 58, fallback-ineligible 467, follow 531, unset 69 | 6 | 17 |
| IntelligentDesign | 181 | 0 | 1 | 389.25 | 59 | 0 | 0 | 0 | 0.000057034 | 1.46587e-7 | 1.47076e-7 | dry-run 13, fallback-ineligible 112, follow 46, unset 10 | 121 | 35 |
| Lamarck | 322 | 0 | 0 | 282.72 | 25 | 0 | 0 | 290 | 0.000225586 | 0.00000104647 | 8.11077e-7 | dry-run 34, fallback-ineligible 190, follow 69, unset 29 | 7 | 0 |
| Ockham | 234 | 0 | 1 | 194.22 | 56 | 0 | 0 | 176 | 0.0002097 | 4.7926e-7 | 0.00000102927 | dry-run 14, fallback-ineligible 106, follow 99, unset 15 | 1 | 4 |
| discovery | 177 | 0 | 0 | 168.44 | 0 | 0 | 37 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 37, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 722 | 18 | 4 | 982.86 | 658 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 27, unset 70 | 34 | 658 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 204 | 0 | 0 | 40.55 |  |
| exchange | 180 | 0 | 1 | 50.83 |  |
| fx | 187 | 0 | 0 | 66.93 |  |
| industry | 182 | 0 | 0 | 115.78 |  |
| location | 212 | 1 | 1 | 137.42 |  |
| team | 575 | 2 | 2 | 672.25 | none 7, samples 540 |
| team-ID | 176 | 0 | 0 | 122.80 |  |
| team-backprop | 175 | 0 | 0 | 28.64 |  |
| team-discovery | 172 | 0 | 0 | 67.31 | none 63 |
| team-forests | 193 | 0 | 0 | 0.79 |  |
| team-lamarck | 176 | 4 | 0 | 136.53 |  |
| team-ockham | 164 | 0 | 0 | 0.67 |  |
| team-terminal | 186 | 0 | 0 | 11.65 | samples 152 |
