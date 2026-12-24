# Producer return (producer-return-v1)

Generated: 2026-12-24T08:15:00.000Z | GRQ version: 1.2.251 | Window: 28 days | Half-life: 7 days

Coverage: 17910 rows, 2026-11-27T16:56:36.000Z → 2026-12-24T06:59:32.000Z, 26.6 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 10.75 | 0.344968 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-24T05:22:11.000Z | 4527 | 0.12 | 0.988187 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 7 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 8 |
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
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 12 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 99 |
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

Follow: eligible: 26.388252314814814 days of ledger coverage, 21 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 26.549270833333335 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 26.512650462962963 days of ledger coverage, 21 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 13 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6234.43 | 0 |

Follow share in the after-window: 2106 of 2245 producer runs (93.8%)

## elephant

Coverage: 1760 rows, 2026-11-27T17:45:00.000Z → 2026-12-24T03:04:05.000Z, 26.4 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 136 | 0 | 0 | 81.90 | 0 | 0 | 0 | 0 | 94 | 0 | 0 | 0 | dry-run 133, unset 3 | 42 | 0 |
| Forests | 351 | 1 | 1 | 307.00 | 118 | 113 | 0 | 0 | 229 | 0.00265181 | 0.0000119915 | 0.0000100981 | dry-run 339, unset 12 | 2 | 5 |
| IntelligentDesign | 116 | 0 | 1 | 270.63 | 63 | 14 | 0 | 0 | 0 | 0.000242288 | 2.53495e-7 | 6.12217e-7 | dry-run 111, unset 5 | 52 | 49 |
| Lamarck | 226 | 0 | 0 | 191.78 | 20 | 19 | 0 | 0 | 204 | 0.000112575 | 6.68959e-7 | 6.22425e-7 | dry-run 215, unset 11 | 2 | 1 |
| Ockham | 100 | 0 | 1 | 80.65 | 15 | 14 | 0 | 0 | 83 | 0.0000361822 | 5.87547e-7 | 5.07232e-7 | dry-run 95, unset 5 | 1 | 1 |
| discovery | 120 | 0 | 0 | 95.76 | 3 | 2 | 1 | 49 | 0 | 0.0000141068 | 7.68833e-7 | 4.39902e-7 | dry-run 110, unset 10 | 67 | 1 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 115 | 99 | 0 | 15.15 |  |
| actualsValidation | 108 | 49 | 0 | 8.44 |  |
| fxDaily | 121 | 0 | 0 | 6.43 |  |
| quality | 115 | 18 | 1 | 104.90 | none 26 |
| snapshot | 124 | 0 | 0 | 32.01 | none 63, samples 2, skipped 59 |
| validation | 128 | 0 | 2 | 673.59 |  |

## other

Coverage: 3118 rows, 2026-11-27T16:56:36.000Z → 2026-12-24T06:59:32.000Z, 26.6 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 72 | 1 | 0 | 106.55 | 18 | 5 | 0 | 0 | 0 | 0.000013837 | 0 | 8.70659e-8 | unset 72 | 53 | 13 |
| learn | 467 | 0 | 1 | 588.72 | 44 | 0 | 0 | 0 | 413 | 0 | 0 | 0 | unset 467 | 9 | 44 |
| sampler | 677 | 277 | 1 | 1157.20 | 433 | 42 | 0 | 0 | 11 | 4.42372e-8 | 9.99685e-11 | 6.40299e-11 | unset 677 | 43 | 391 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 8 | 2 | 0 | 590.10 |  |
| easy | 813 | 9 | 0 | 1204.06 |  |
| industry | 82 | 8 | 0 | 46.64 |  |
| location | 68 | 13 | 0 | 35.66 |  |
| scorer | 850 | 614 | 2 | 624.15 |  |
| worldUncertaintyIndex | 81 | 0 | 0 | 0.37 |  |

## rocket

Coverage: 4825 rows, 2026-11-27T17:02:08.000Z → 2026-12-24T06:13:05.000Z, 26.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1205 | 0 | 4 | 1748.97 | 34 | 0 | 0 | 0 | 1140 | 0 | 0 | 0 | dry-run 1150, fallback-no-table 1, unset 54 | 26 | 34 |
| sampler | 3080 | 102 | 14 | 3907.83 | 2941 | 189 | 0 | 0 | 35 | 0.0000249091 | 1.62138e-8 | 1.05445e-8 | dry-run 2893, fallback-no-table 2, unset 185 | 87 | 2752 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 540 | 3 | 2 | 631.52 | none 2, samples 520 |

## sloth

Coverage: 8207 rows, 2026-11-27T17:03:58.000Z → 2026-12-24T05:22:11.000Z, 26.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 208 | 0 | 0 | 113.20 | 0 | 0 | 0 | 0 | 172 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 83, unset 10 | 36 | 0 |
| Forests | 1948 | 2 | 5 | 1683.44 | 704 | 669 | 0 | 0 | 1231 | 0.0145136 | 0.00000947328 | 0.00000907359 | dry-run 58, fallback-ineligible 467, follow 1354, unset 69 | 6 | 35 |
| IntelligentDesign | 238 | 0 | 1 | 516.20 | 81 | 35 | 0 | 0 | 0 | 0.0000908501 | 2.22815e-7 | 1.9595e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 102, unset 10 | 156 | 46 |
| Lamarck | 414 | 0 | 0 | 359.24 | 27 | 27 | 0 | 0 | 380 | 0.000231822 | 4.02493e-7 | 5.54714e-7 | dry-run 34, fallback-ineligible 190, follow 161, unset 29 | 7 | 0 |
| Ockham | 370 | 0 | 2 | 310.10 | 118 | 109 | 0 | 0 | 249 | 0.000339098 | 9.39966e-7 | 0.00000101995 | dry-run 14, fallback-ineligible 106, follow 235, unset 15 | 1 | 9 |
| discovery | 236 | 0 | 0 | 188.54 | 3 | 3 | 3 | 90 | 0 | 0.00000135777 | 5.3737e-8 | 2.45123e-8 | dry-run 12, fallback-ineligible 113, follow 96, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 769 | 18 | 4 | 1042.22 | 705 | 14 | 0 | 0 | 25 | 0.00000540676 | 6.58854e-8 | 1.29692e-8 | dry-run 67, fallback-ineligible 558, follow 74, unset 70 | 34 | 691 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 294 | 0 | 2 | 57.67 |  |
| exchange | 247 | 0 | 1 | 83.34 |  |
| fx | 256 | 0 | 0 | 87.03 |  |
| industry | 269 | 0 | 0 | 171.92 |  |
| location | 294 | 1 | 1 | 190.66 |  |
| team | 792 | 2 | 4 | 924.37 | none 13, samples 746 |
| team-ID | 247 | 0 | 0 | 174.22 |  |
| team-backprop | 258 | 0 | 0 | 44.62 |  |
| team-discovery | 249 | 0 | 0 | 98.83 | none 140 |
| team-forests | 274 | 0 | 0 | 1.15 |  |
| team-lamarck | 242 | 4 | 1 | 190.31 |  |
| team-ockham | 258 | 0 | 0 | 1.09 |  |
| team-terminal | 264 | 0 | 0 | 16.47 | samples 220 |
