# Producer return (producer-return-v1)

Generated: 2026-12-14T23:43:59.000Z | GRQ version: 1.2.160 | Window: 28 days | Half-life: 7 days

Coverage: 11225 rows, 2026-11-27T16:56:36.000Z → 2026-12-14T22:56:19.000Z, 17.2 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 1.39 | 0.871121 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-14T22:56:19.000Z | 498 | 0.03 | 0.996728 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 12 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 55 |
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
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 13 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 98 |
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

Follow: eligible: 17.079432870370372 days of ledger coverage, 11 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 17.202002314814816 days of ledger coverage, 11 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 17.2446875 days of ledger coverage, 11 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 3 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 4 | 0 | 1820.6 | 0 |

Follow share in the after-window: 500 of 638 producer runs (78.4%)

## elephant

Coverage: 1158 rows, 2026-11-27T17:45:00.000Z → 2026-12-14T19:39:23.000Z, 17.1 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 92 | 0 | 0 | 53.82 | 0 | 0 | 0 | 64 | 0 | 0 | 0 | dry-run 89, unset 3 | 28 | 0 |
| Forests | 225 | 1 | 1 | 194.41 | 62 | 0 | 0 | 159 | 0.0014785 | 0.0000253831 | 0.00000779423 | dry-run 213, unset 12 | 2 | 2 |
| IntelligentDesign | 75 | 0 | 0 | 176.08 | 40 | 0 | 0 | 0 | 0.000212875 | 0 | 0.00000118806 | dry-run 70, unset 5 | 35 | 30 |
| Lamarck | 143 | 0 | 0 | 121.13 | 15 | 0 | 0 | 126 | 0.0000601852 | 0 | 4.92354e-7 | dry-run 132, unset 11 | 2 | 1 |
| Ockham | 67 | 0 | 0 | 52.92 | 5 | 0 | 0 | 61 | 0.0000179871 | 0 | 3.36906e-7 | dry-run 62, unset 5 | 1 | 1 |
| discovery | 79 | 0 | 0 | 78.47 | 0 | 0 | 12 | 0 | 0 | 0 | 0 | dry-run 69, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 77 | 77 | 0 | 8.51 |  |
| actualsValidation | 78 | 49 | 0 | 4.43 |  |
| fxDaily | 81 | 0 | 0 | 3.88 |  |
| quality | 80 | 10 | 1 | 62.86 | none 15 |
| snapshot | 76 | 0 | 0 | 18.74 | none 63, skipped 13 |
| validation | 85 | 0 | 1 | 439.77 |  |

## other

Coverage: 1905 rows, 2026-11-27T16:56:36.000Z → 2026-12-14T20:58:36.000Z, 17.2 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 51 | 0 | 0 | 78.45 | 13 | 0 | 0 | 0 | 0.000013837 | n/a | 1.76373e-7 | unset 51 | 38 | 8 |
| learn | 305 | 0 | 1 | 379.31 | 27 | 0 | 0 | 268 | 0 | 0 | 0 | unset 305 | 9 | 27 |
| sampler | 337 | 86 | 1 | 763.93 | 294 | 0 | 0 | 7 | 0 | 0 | 0 | unset 337 | 29 | 294 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 4 | 1 | 0 | 351.71 |  |
| easy | 513 | 6 | 0 | 769.40 |  |
| industry | 62 | 0 | 0 | 39.19 |  |
| location | 40 | 0 | 0 | 25.88 |  |
| scorer | 543 | 506 | 1 | 403.57 |  |
| worldUncertaintyIndex | 50 | 0 | 0 | 0.22 |  |

## rocket

Coverage: 3079 rows, 2026-11-27T17:02:08.000Z → 2026-12-14T21:53:01.000Z, 17.2 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 754 | 0 | 1 | 1105.97 | 23 | 0 | 0 | 705 | 0 | 0 | 0 | dry-run 699, fallback-no-table 1, unset 54 | 24 | 23 |
| sampler | 1982 | 102 | 7 | 2557.39 | 1861 | 0 | 0 | 26 | 0 | 0 | 0 | dry-run 1795, fallback-no-table 2, unset 185 | 85 | 1861 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 343 | 3 | 1 | 402.10 | none 2, samples 324 |

## sloth

Coverage: 5083 rows, 2026-11-27T17:03:58.000Z → 2026-12-14T22:56:19.000Z, 17.2 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 142 | 0 | 0 | 77.54 | 0 | 0 | 0 | 115 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 17, unset 10 | 27 | 0 |
| Forests | 904 | 0 | 0 | 791.24 | 273 | 0 | 0 | 625 | 0.00699917 | 0.0000173308 | 0.00000902642 | dry-run 58, fallback-ineligible 467, follow 310, unset 69 | 6 | 15 |
| IntelligentDesign | 158 | 0 | 1 | 342.56 | 42 | 0 | 0 | 0 | 0.0000560415 | 3.73027e-7 | 1.66605e-7 | dry-run 13, fallback-ineligible 112, follow 23, unset 10 | 115 | 20 |
| Lamarck | 291 | 0 | 0 | 256.81 | 22 | 0 | 0 | 262 | 0.000185669 | 0 | 7.18059e-7 | dry-run 34, fallback-ineligible 190, follow 38, unset 29 | 7 | 0 |
| Ockham | 204 | 0 | 1 | 168.68 | 44 | 0 | 0 | 158 | 0.000189391 | 5.22991e-8 | 0.00000110782 | dry-run 14, fallback-ineligible 106, follow 69, unset 15 | 1 | 4 |
| discovery | 165 | 0 | 0 | 165.70 | 0 | 0 | 25 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 25, unset 15 | 140 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | n/a | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 713 | 18 | 4 | 971.69 | 650 | 0 | 0 | 24 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 18, unset 70 | 34 | 650 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 182 | 0 | 0 | 36.34 |  |
| exchange | 154 | 0 | 1 | 39.76 |  |
| fx | 164 | 0 | 0 | 60.32 |  |
| industry | 163 | 0 | 0 | 104.22 |  |
| location | 178 | 1 | 1 | 115.39 |  |
| team | 504 | 2 | 2 | 589.82 | none 7, samples 469 |
| team-ID | 150 | 0 | 0 | 103.61 |  |
| team-backprop | 149 | 0 | 0 | 23.91 |  |
| team-discovery | 151 | 0 | 0 | 58.73 | none 42 |
| team-forests | 165 | 0 | 0 | 0.67 |  |
| team-lamarck | 157 | 4 | 0 | 120.91 |  |
| team-ockham | 143 | 0 | 0 | 0.58 |  |
| team-terminal | 167 | 0 | 0 | 10.31 | samples 135 |
