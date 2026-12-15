# Producer return (producer-return-v1)

Generated: 2026-12-15T12:24:29.000Z | GRQ version: 1.2.165 | Window: 28 days | Half-life: 7 days

Coverage: 11603 rows, 2026-11-27T16:56:36.000Z → 2026-12-15T11:10:49.000Z, 17.8 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 1.92 | 0.826736 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-15T11:10:49.000Z | 715 | 0.05 | 0.994947 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 12 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 56 |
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
| Lamarck | 2 | 20 | 15 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 97 |
| Ockham | 1 | 10 | 17 |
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

Follow: eligible: 17.66925925925926 days of ledger coverage, 12 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 17.756030092592592 days of ledger coverage, 12 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 17.703541666666666 days of ledger coverage, 12 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 4 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 5 | 0 | 2077.97 | 0 |

Follow share in the after-window: 576 of 714 producer runs (80.7%)

## elephant

Coverage: 1195 rows, 2026-11-27T17:45:00.000Z → 2026-12-15T09:48:44.000Z, 17.7 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 96 | 0 | 0 | 56.30 | 0 | 0 | 0 | 68 | 0 | 0 | 0 | dry-run 93, unset 3 | 28 | 0 |
| Forests | 234 | 1 | 1 | 203.52 | 65 | 0 | 0 | 165 | 0.00164018 | 0.0000222674 | 0.00000838613 | dry-run 222, unset 12 | 2 | 2 |
| IntelligentDesign | 76 | 0 | 0 | 178.55 | 41 | 0 | 0 | 0 | 0.000212875 | 0 | 0.00000116056 | dry-run 71, unset 5 | 35 | 31 |
| Lamarck | 151 | 0 | 0 | 128.14 | 15 | 0 | 0 | 134 | 0.0000601852 | 0 | 4.58973e-7 | dry-run 140, unset 11 | 2 | 1 |
| Ockham | 67 | 0 | 0 | 52.92 | 5 | 0 | 0 | 61 | 0.0000179871 | 0 | 3.35697e-7 | dry-run 62, unset 5 | 1 | 1 |
| discovery | 81 | 0 | 0 | 78.80 | 0 | 0 | 14 | 0 | 0 | 0 | 0 | dry-run 71, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 78 | 78 | 0 | 8.84 |  |
| actualsValidation | 81 | 49 | 0 | 4.78 |  |
| fxDaily | 84 | 0 | 0 | 3.99 |  |
| quality | 83 | 10 | 1 | 63.61 | none 16 |
| snapshot | 78 | 0 | 0 | 19.19 | none 63, skipped 15 |
| validation | 86 | 0 | 1 | 443.59 |  |

## other

Coverage: 1976 rows, 2026-11-27T16:56:36.000Z → 2026-12-15T08:45:14.000Z, 17.7 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 52 | 0 | 0 | 80.35 | 13 | 0 | 0 | 0 | 0.000013837 | 0 | 1.71373e-7 | unset 52 | 39 | 8 |
| learn | 319 | 0 | 1 | 394.56 | 29 | 0 | 0 | 280 | 0 | 0 | 0 | unset 319 | 9 | 29 |
| sampler | 350 | 87 | 1 | 787.45 | 305 | 0 | 0 | 7 | 0 | 0 | 0 | unset 350 | 30 | 305 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 4 | 1 | 0 | 351.71 |  |
| easy | 537 | 7 | 0 | 805.41 |  |
| industry | 63 | 0 | 0 | 39.89 |  |
| location | 40 | 0 | 0 | 25.88 |  |
| scorer | 560 | 516 | 1 | 411.78 |  |
| worldUncertaintyIndex | 51 | 0 | 0 | 0.22 |  |

## rocket

Coverage: 3182 rows, 2026-11-27T17:02:08.000Z → 2026-12-15T11:10:49.000Z, 17.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 778 | 0 | 1 | 1140.41 | 25 | 0 | 0 | 727 | 0 | 0 | 0 | dry-run 723, fallback-no-table 1, unset 54 | 24 | 25 |
| sampler | 2047 | 102 | 7 | 2637.06 | 1926 | 0 | 0 | 26 | 0 | 0 | 0 | dry-run 1860, fallback-no-table 2, unset 185 | 85 | 1926 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 357 | 3 | 1 | 418.57 | none 2, samples 338 |

## sloth

Coverage: 5250 rows, 2026-11-27T17:03:58.000Z → 2026-12-15T09:57:04.000Z, 17.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 145 | 0 | 0 | 78.80 | 0 | 0 | 0 | 118 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 20, unset 10 | 27 | 0 |
| Forests | 949 | 0 | 0 | 835.31 | 285 | 0 | 0 | 658 | 0.00735131 | 0.0000148115 | 0.00000903076 | dry-run 58, fallback-ineligible 467, follow 355, unset 69 | 6 | 15 |
| IntelligentDesign | 168 | 0 | 1 | 365.10 | 50 | 0 | 0 | 0 | 0.000057034 | 2.19777e-7 | 1.58548e-7 | dry-run 13, fallback-ineligible 112, follow 33, unset 10 | 117 | 26 |
| Lamarck | 298 | 0 | 0 | 262.79 | 25 | 0 | 0 | 266 | 0.000225586 | 0.00000219074 | 8.76952e-7 | dry-run 34, fallback-ineligible 190, follow 45, unset 29 | 7 | 0 |
| Ockham | 209 | 0 | 1 | 172.86 | 46 | 0 | 0 | 161 | 0.000190841 | 1.0566e-7 | 0.00000107952 | dry-run 14, fallback-ineligible 106, follow 74, unset 15 | 1 | 4 |
| discovery | 169 | 0 | 0 | 166.48 | 0 | 0 | 29 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 29, unset 15 | 140 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | n/a | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 715 | 18 | 4 | 974.05 | 652 | 0 | 0 | 24 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 20, unset 70 | 34 | 652 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 186 | 0 | 0 | 37.11 |  |
| exchange | 163 | 0 | 1 | 42.31 |  |
| fx | 170 | 0 | 0 | 62.24 |  |
| industry | 167 | 0 | 0 | 106.65 |  |
| location | 188 | 1 | 1 | 121.88 |  |
| team | 519 | 2 | 2 | 607.43 | none 7, samples 484 |
| team-ID | 159 | 0 | 0 | 110.23 |  |
| team-backprop | 154 | 0 | 0 | 24.99 |  |
| team-discovery | 157 | 0 | 0 | 61.73 | none 48 |
| team-forests | 175 | 0 | 0 | 0.71 |  |
| team-lamarck | 164 | 4 | 0 | 126.62 |  |
| team-ockham | 146 | 0 | 0 | 0.59 |  |
| team-terminal | 170 | 0 | 0 | 10.58 | samples 138 |
