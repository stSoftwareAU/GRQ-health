# Producer return (producer-return-v1)

Generated: 2026-12-19T06:08:50.000Z | GRQ version: 1.2.198 | Window: 28 days | Half-life: 7 days

Coverage: 14194 rows, 2026-11-27T16:56:36.000Z → 2026-12-19T05:20:02.000Z, 21.5 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 5.66 | 0.570911 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-19T05:20:02.000Z | 2277 | 0.03 | 0.99665 |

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

Follow: eligible: 21.42679398148148 days of ledger coverage, 16 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 21.482256944444444 days of ledger coverage, 16 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 21.511157407407406 days of ledger coverage, 16 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 8 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 9 | 0 | 3836.85 | 0 |

Follow share in the after-window: 1233 of 1371 producer runs (89.9%)

## elephant

Coverage: 1462 rows, 2026-11-27T17:45:00.000Z → 2026-12-19T03:59:35.000Z, 21.4 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 118 | 0 | 0 | 70.33 | 0 | 0 | 0 | 83 | 0 | 0 | 0 | dry-run 115, unset 3 | 35 | 0 |
| Forests | 291 | 1 | 1 | 254.45 | 91 | 0 | 0 | 196 | 0.00246472 | 0.0000180393 | 0.0000111777 | dry-run 279, unset 12 | 2 | 3 |
| IntelligentDesign | 96 | 0 | 0 | 222.50 | 58 | 0 | 0 | 0 | 0.000240849 | 4.12e-7 | 9.58175e-7 | dry-run 91, unset 5 | 38 | 45 |
| Lamarck | 188 | 0 | 0 | 159.86 | 18 | 0 | 0 | 168 | 0.0000971091 | 7.9584e-7 | 6.40969e-7 | dry-run 177, unset 11 | 2 | 1 |
| Ockham | 82 | 0 | 0 | 65.85 | 9 | 0 | 0 | 72 | 0.000019021 | 6.39363e-8 | 2.54043e-7 | dry-run 77, unset 5 | 1 | 1 |
| discovery | 95 | 0 | 0 | 82.05 | 0 | 0 | 28 | 0 | 0 | 0 | 0 | dry-run 85, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 92 | 92 | 0 | 10.79 |  |
| actualsValidation | 94 | 49 | 0 | 6.40 |  |
| fxDaily | 105 | 0 | 0 | 5.21 |  |
| quality | 97 | 13 | 1 | 80.24 | none 21 |
| snapshot | 100 | 0 | 0 | 23.75 | none 63, skipped 37 |
| validation | 104 | 0 | 1 | 537.91 |  |

## other

Coverage: 2355 rows, 2026-11-27T16:56:36.000Z → 2026-12-19T02:31:00.000Z, 21.4 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 59 | 0 | 0 | 90.79 | 17 | 0 | 0 | 0 | 0.000013837 | 0 | 1.3838e-7 | unset 59 | 42 | 12 |
| learn | 385 | 0 | 1 | 473.75 | 37 | 0 | 0 | 338 | 0 | 0 | 0 | unset 385 | 9 | 37 |
| sampler | 401 | 90 | 1 | 928.51 | 347 | 0 | 0 | 8 | 0 | 0 | 0 | unset 401 | 37 | 347 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 6 | 1 | 0 | 500.61 |  |
| easy | 645 | 9 | 0 | 964.91 |  |
| industry | 66 | 0 | 0 | 41.74 |  |
| location | 52 | 0 | 0 | 33.64 |  |
| scorer | 680 | 585 | 1 | 501.82 |  |
| worldUncertaintyIndex | 61 | 0 | 0 | 0.27 |  |

## rocket

Coverage: 3875 rows, 2026-11-27T17:02:08.000Z → 2026-12-19T04:36:35.000Z, 21.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 947 | 0 | 1 | 1384.38 | 30 | 0 | 0 | 891 | 0 | 0 | 0 | dry-run 892, fallback-no-table 1, unset 54 | 24 | 30 |
| sampler | 2494 | 102 | 7 | 3190.40 | 2367 | 0 | 0 | 30 | 0 | 0 | 0 | dry-run 2307, fallback-no-table 2, unset 185 | 87 | 2367 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 434 | 3 | 1 | 507.98 | none 2, samples 415 |

## sloth

Coverage: 6502 rows, 2026-11-27T17:03:58.000Z → 2026-12-19T05:20:02.000Z, 21.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 173 | 0 | 0 | 93.30 | 0 | 0 | 0 | 142 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 48, unset 10 | 31 | 0 |
| Forests | 1377 | 0 | 0 | 1205.21 | 473 | 0 | 0 | 898 | 0.0127869 | 0.0000147305 | 0.0000116321 | dry-run 58, fallback-ineligible 467, follow 783, unset 69 | 6 | 23 |
| IntelligentDesign | 196 | 0 | 1 | 422.62 | 68 | 0 | 0 | 0 | 0.0000710681 | 2.32908e-7 | 1.78913e-7 | dry-run 13, fallback-ineligible 112, follow 61, unset 10 | 127 | 42 |
| Lamarck | 356 | 0 | 0 | 311.09 | 25 | 0 | 0 | 324 | 0.000225586 | 6.00076e-7 | 7.07941e-7 | dry-run 34, fallback-ineligible 190, follow 103, unset 29 | 7 | 0 |
| Ockham | 276 | 0 | 1 | 229.87 | 74 | 0 | 0 | 200 | 0.000245047 | 7.07217e-7 | 9.93089e-7 | dry-run 14, fallback-ineligible 106, follow 141, unset 15 | 1 | 4 |
| discovery | 200 | 0 | 0 | 172.51 | 0 | 0 | 60 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 60, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 731 | 18 | 4 | 994.85 | 667 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 36, unset 70 | 34 | 667 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 228 | 0 | 0 | 45.40 |  |
| exchange | 200 | 0 | 1 | 61.58 |  |
| fx | 204 | 0 | 0 | 72.00 |  |
| industry | 208 | 0 | 0 | 132.52 |  |
| location | 230 | 1 | 1 | 149.06 |  |
| team | 636 | 2 | 2 | 743.15 | none 8, samples 600 |
| team-ID | 200 | 0 | 0 | 140.05 |  |
| team-backprop | 203 | 0 | 0 | 33.69 |  |
| team-discovery | 203 | 0 | 0 | 80.09 | none 94 |
| team-forests | 209 | 0 | 0 | 0.86 |  |
| team-lamarck | 193 | 4 | 0 | 150.33 |  |
| team-ockham | 185 | 0 | 0 | 0.75 |  |
| team-terminal | 214 | 0 | 0 | 13.50 | samples 178 |
