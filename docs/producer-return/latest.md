# Producer return (producer-return-v1)

Generated: 2026-12-17T10:01:50.000Z | GRQ version: 1.2.190 | Window: 28 days | Half-life: 7 days

Coverage: 12881 rows, 2026-11-27T16:56:36.000Z → 2026-12-17T08:56:38.000Z, 19.7 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 3.82 | 0.684887 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-17T08:56:38.000Z | 1468 | 0.05 | 0.995527 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 11 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 56 |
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
| Forests | 4 | 40 | 102 |
| Ockham | 1 | 10 | 14 |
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

Follow: eligible: 19.26736111111111 days of ledger coverage, 14 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 19.660451388888887 days of ledger coverage, 14 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 19.661574074074075 days of ledger coverage, 14 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 6 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 7 | 0 | 2938.24 | 0 |

Follow share in the after-window: 890 of 1028 producer runs (86.6%)

## elephant

Coverage: 1311 rows, 2026-11-27T17:45:00.000Z → 2026-12-17T00:10:00.000Z, 19.3 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 106 | 0 | 0 | 62.96 | 0 | 0 | 0 | 73 | 0 | 0 | 0 | dry-run 103, unset 3 | 33 | 0 |
| Forests | 258 | 1 | 1 | 225.85 | 73 | 0 | 0 | 181 | 0.00201425 | 0.000019507 | 0.00000980653 | dry-run 246, unset 12 | 2 | 2 |
| IntelligentDesign | 83 | 0 | 0 | 191.49 | 46 | 0 | 0 | 0 | 0.000237401 | 6.64901e-7 | 0.00000119356 | dry-run 78, unset 5 | 37 | 35 |
| Lamarck | 167 | 0 | 0 | 142.34 | 16 | 0 | 0 | 149 | 0.0000912925 | 0.0000010772 | 6.78073e-7 | dry-run 156, unset 11 | 2 | 1 |
| Ockham | 71 | 0 | 0 | 56.58 | 6 | 0 | 0 | 64 | 0.0000181708 | 2.66022e-8 | 3.05684e-7 | dry-run 66, unset 5 | 1 | 1 |
| discovery | 85 | 0 | 0 | 80.00 | 0 | 0 | 18 | 0 | 0 | 0 | 0 | dry-run 75, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 87 | 87 | 0 | 10.07 |  |
| actualsValidation | 89 | 49 | 0 | 5.82 |  |
| fxDaily | 92 | 0 | 0 | 4.72 |  |
| quality | 89 | 13 | 1 | 77.15 | none 19 |
| snapshot | 88 | 0 | 0 | 20.92 | none 63, skipped 25 |
| validation | 96 | 0 | 1 | 495.02 |  |

## other

Coverage: 2164 rows, 2026-11-27T16:56:36.000Z → 2026-12-17T08:15:14.000Z, 19.6 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 54 | 0 | 0 | 83.48 | 15 | 0 | 0 | 0 | 0.000013837 | 0 | 1.61353e-7 | unset 54 | 39 | 10 |
| learn | 353 | 0 | 1 | 433.70 | 34 | 0 | 0 | 309 | 0 | 0 | 0 | unset 353 | 9 | 34 |
| sampler | 374 | 87 | 1 | 859.35 | 325 | 0 | 0 | 8 | 0 | 0 | 0 | unset 374 | 33 | 325 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 5 | 1 | 0 | 437.31 |  |
| easy | 597 | 9 | 0 | 895.47 |  |
| industry | 65 | 0 | 0 | 41.14 |  |
| location | 47 | 0 | 0 | 30.38 |  |
| scorer | 614 | 568 | 1 | 453.54 |  |
| worldUncertaintyIndex | 55 | 0 | 0 | 0.24 |  |

## rocket

Coverage: 3538 rows, 2026-11-27T17:02:08.000Z → 2026-12-17T08:53:11.000Z, 19.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 871 | 0 | 1 | 1273.99 | 27 | 0 | 0 | 818 | 0 | 0 | 0 | dry-run 816, fallback-no-table 1, unset 54 | 24 | 27 |
| sampler | 2268 | 102 | 7 | 2908.78 | 2144 | 0 | 0 | 28 | 0 | 0 | 0 | dry-run 2081, fallback-no-table 2, unset 185 | 86 | 2144 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 399 | 3 | 1 | 467.49 | none 2, samples 380 |

## sloth

Coverage: 5868 rows, 2026-11-27T17:03:58.000Z → 2026-12-17T08:56:38.000Z, 19.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 155 | 0 | 0 | 84.68 | 0 | 0 | 0 | 125 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 30, unset 10 | 30 | 0 |
| Forests | 1156 | 0 | 0 | 1016.32 | 369 | 0 | 0 | 781 | 0.0112678 | 0.0000183988 | 0.000012061 | dry-run 58, fallback-ineligible 467, follow 562, unset 69 | 6 | 17 |
| IntelligentDesign | 184 | 0 | 1 | 393.92 | 60 | 0 | 0 | 0 | 0.000057034 | 1.3773e-7 | 1.44739e-7 | dry-run 13, fallback-ineligible 112, follow 49, unset 10 | 123 | 36 |
| Lamarck | 327 | 0 | 0 | 287.05 | 25 | 0 | 0 | 295 | 0.000225586 | 9.39726e-7 | 7.95554e-7 | dry-run 34, fallback-ineligible 190, follow 74, unset 29 | 7 | 0 |
| Ockham | 237 | 0 | 1 | 196.81 | 57 | 0 | 0 | 178 | 0.000212518 | 5.12759e-7 | 0.00000102584 | dry-run 14, fallback-ineligible 106, follow 102, unset 15 | 1 | 4 |
| discovery | 182 | 0 | 0 | 169.29 | 0 | 0 | 42 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 42, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 725 | 18 | 4 | 987.14 | 661 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 30, unset 70 | 34 | 661 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 206 | 0 | 0 | 40.98 |  |
| exchange | 181 | 0 | 1 | 51.36 |  |
| fx | 191 | 0 | 0 | 68.33 |  |
| industry | 185 | 0 | 0 | 117.85 |  |
| location | 216 | 1 | 1 | 139.99 |  |
| team | 584 | 2 | 2 | 682.88 | none 7, samples 549 |
| team-ID | 177 | 0 | 0 | 123.32 |  |
| team-backprop | 179 | 0 | 0 | 29.40 |  |
| team-discovery | 176 | 0 | 0 | 69.02 | none 67 |
| team-forests | 195 | 0 | 0 | 0.80 |  |
| team-lamarck | 176 | 4 | 0 | 136.53 |  |
| team-ockham | 165 | 0 | 0 | 0.67 |  |
| team-terminal | 191 | 0 | 0 | 11.98 | samples 157 |
