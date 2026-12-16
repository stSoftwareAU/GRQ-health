# Producer return (producer-return-v1)

Generated: 2026-12-16T08:05:24.000Z | GRQ version: 1.2.178 | Window: 28 days | Half-life: 7 days

Coverage: 12149 rows, 2026-11-27T16:56:36.000Z → 2026-12-16T07:29:20.000Z, 18.6 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 2.74 | 0.762255 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-16T06:38:25.000Z | 1029 | 0.06 | 0.994036 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 11 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 57 |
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
| Lamarck | 2 | 20 | 14 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 100 |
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

Follow: eligible: 18.43667824074074 days of ledger coverage, 13 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 18.51215277777778 days of ledger coverage, 13 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 18.600949074074073 days of ledger coverage, 13 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 5 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 6 | 0 | 2433.33 | 0 |

Follow share in the after-window: 699 of 837 producer runs (83.5%)

## elephant

Coverage: 1250 rows, 2026-11-27T17:45:00.000Z → 2026-12-16T04:13:49.000Z, 18.4 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 102 | 0 | 0 | 60.31 | 0 | 0 | 0 | 71 | 0 | 0 | 0 | dry-run 99, unset 3 | 31 | 0 |
| Forests | 243 | 1 | 1 | 212.38 | 68 | 0 | 0 | 171 | 0.00177609 | 0.0000202979 | 0.00000888966 | dry-run 231, unset 12 | 2 | 2 |
| IntelligentDesign | 80 | 0 | 0 | 184.81 | 43 | 0 | 0 | 0 | 0.000212875 | 0 | 0.00000109729 | dry-run 75, unset 5 | 37 | 33 |
| Lamarck | 158 | 0 | 0 | 134.20 | 15 | 0 | 0 | 141 | 0.0000601852 | 0 | 4.28336e-7 | dry-run 147, unset 11 | 2 | 1 |
| Ockham | 70 | 0 | 0 | 55.76 | 6 | 0 | 0 | 63 | 0.0000181708 | 3.02215e-8 | 3.16407e-7 | dry-run 65, unset 5 | 1 | 1 |
| discovery | 83 | 0 | 0 | 79.43 | 0 | 0 | 16 | 0 | 0 | 0 | 0 | dry-run 73, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 80 | 80 | 0 | 9.20 |  |
| actualsValidation | 85 | 49 | 0 | 5.31 |  |
| fxDaily | 88 | 0 | 0 | 4.47 |  |
| quality | 87 | 13 | 1 | 71.24 | none 17 |
| snapshot | 84 | 0 | 0 | 20.31 | none 63, skipped 21 |
| validation | 90 | 0 | 1 | 463.80 |  |

## other

Coverage: 2054 rows, 2026-11-27T16:56:36.000Z → 2026-12-16T03:45:14.000Z, 18.5 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 53 | 0 | 0 | 82.30 | 14 | 0 | 0 | 0 | 0.000013837 | 0 | 1.65769e-7 | unset 53 | 39 | 9 |
| learn | 333 | 0 | 1 | 410.20 | 32 | 0 | 0 | 291 | 0 | 0 | 0 | unset 333 | 9 | 32 |
| sampler | 359 | 87 | 1 | 812.24 | 312 | 0 | 0 | 7 | 0 | 0 | 0 | unset 359 | 32 | 312 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 5 | 1 | 0 | 437.31 |  |
| easy | 561 | 8 | 0 | 841.43 |  |
| industry | 64 | 0 | 0 | 40.49 |  |
| location | 44 | 0 | 0 | 28.44 |  |
| scorer | 581 | 537 | 1 | 428.88 |  |
| worldUncertaintyIndex | 54 | 0 | 0 | 0.24 |  |

## rocket

Coverage: 3332 rows, 2026-11-27T17:02:08.000Z → 2026-12-16T05:19:38.000Z, 18.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 813 | 0 | 1 | 1189.77 | 26 | 0 | 0 | 761 | 0 | 0 | 0 | dry-run 758, fallback-no-table 1, unset 54 | 24 | 26 |
| sampler | 2148 | 102 | 7 | 2760.27 | 2025 | 0 | 0 | 27 | 0 | 0 | 0 | dry-run 1961, fallback-no-table 2, unset 185 | 86 | 2025 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 371 | 3 | 1 | 434.92 | none 2, samples 352 |

## sloth

Coverage: 5513 rows, 2026-11-27T17:03:58.000Z → 2026-12-16T07:29:20.000Z, 18.6 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 148 | 0 | 0 | 80.76 | 0 | 0 | 0 | 120 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 23, unset 10 | 28 | 0 |
| Forests | 1028 | 0 | 0 | 904.82 | 316 | 0 | 0 | 706 | 0.0090918 | 0.0000178642 | 0.0000106156 | dry-run 58, fallback-ineligible 467, follow 434, unset 69 | 6 | 15 |
| IntelligentDesign | 176 | 0 | 1 | 378.90 | 56 | 0 | 0 | 0 | 0.000057034 | 1.71001e-7 | 1.52099e-7 | dry-run 13, fallback-ineligible 112, follow 41, unset 10 | 119 | 32 |
| Lamarck | 310 | 0 | 0 | 272.88 | 25 | 0 | 0 | 278 | 0.000225586 | 0.00000140999 | 8.44518e-7 | dry-run 34, fallback-ineligible 190, follow 57, unset 29 | 7 | 0 |
| Ockham | 221 | 0 | 1 | 183.28 | 51 | 0 | 0 | 168 | 0.000191833 | 1.02413e-7 | 9.98581e-7 | dry-run 14, fallback-ineligible 106, follow 86, unset 15 | 1 | 4 |
| discovery | 173 | 0 | 0 | 167.59 | 0 | 0 | 33 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 33, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 719 | 18 | 4 | 978.92 | 656 | 0 | 0 | 24 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 24, unset 70 | 34 | 656 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 196 | 0 | 0 | 39.06 |  |
| exchange | 171 | 0 | 1 | 45.83 |  |
| fx | 178 | 0 | 0 | 64.31 |  |
| industry | 173 | 0 | 0 | 110.32 |  |
| location | 202 | 1 | 1 | 130.96 |  |
| team | 544 | 2 | 2 | 636.47 | none 7, samples 509 |
| team-ID | 171 | 0 | 0 | 119.02 |  |
| team-backprop | 164 | 0 | 0 | 26.72 |  |
| team-discovery | 168 | 0 | 0 | 65.68 | none 59 |
| team-forests | 187 | 0 | 0 | 0.76 |  |
| team-lamarck | 170 | 4 | 0 | 131.69 |  |
| team-ockham | 157 | 0 | 0 | 0.63 |  |
| team-terminal | 177 | 0 | 0 | 11.15 | samples 144 |
