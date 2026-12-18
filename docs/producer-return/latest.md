# Producer return (producer-return-v1)

Generated: 2026-12-18T11:24:39.000Z | GRQ version: 1.2.196 | Window: 28 days | Half-life: 7 days

Coverage: 13633 rows, 2026-11-27T16:56:36.000Z → 2026-12-18T10:46:34.000Z, 20.7 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 4.88 | 0.616795 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-18T09:52:56.000Z | 1929 | 0.06 | 0.993713 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 10 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 4 |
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

Follow: eligible: 20.46025462962963 days of ledger coverage, 15 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 20.689189814814814 days of ledger coverage, 15 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 20.737916666666667 days of ledger coverage, 15 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 7 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 8 | 0 | 3451.57 | 0 |

Follow share in the after-window: 1086 of 1224 producer runs (88.7%)

## elephant

Coverage: 1389 rows, 2026-11-27T17:45:00.000Z → 2026-12-18T04:47:46.000Z, 20.5 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 110 | 0 | 0 | 64.80 | 0 | 0 | 0 | 77 | 0 | 0 | 0 | dry-run 107, unset 3 | 33 | 0 |
| Forests | 277 | 1 | 1 | 242.54 | 83 | 0 | 0 | 190 | 0.00242413 | 0.000020883 | 0.0000114695 | dry-run 265, unset 12 | 2 | 3 |
| IntelligentDesign | 89 | 0 | 0 | 204.33 | 51 | 0 | 0 | 0 | 0.000240849 | 5.62524e-7 | 0.00000109893 | dry-run 84, unset 5 | 38 | 38 |
| Lamarck | 174 | 0 | 0 | 148.09 | 18 | 0 | 0 | 154 | 0.0000971091 | 0.00000106643 | 7.0708e-7 | dry-run 163, unset 11 | 2 | 1 |
| Ockham | 78 | 0 | 0 | 62.34 | 8 | 0 | 0 | 69 | 0.0000182067 | 1.73435e-8 | 2.61747e-7 | dry-run 73, unset 5 | 1 | 1 |
| discovery | 90 | 0 | 0 | 81.13 | 0 | 0 | 23 | 0 | 0 | 0 | 0 | dry-run 80, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 89 | 89 | 0 | 10.40 |  |
| actualsValidation | 93 | 49 | 0 | 6.27 |  |
| fxDaily | 99 | 0 | 0 | 4.97 |  |
| quality | 96 | 13 | 1 | 80.22 | none 21 |
| snapshot | 93 | 0 | 0 | 22.49 | none 63, skipped 30 |
| validation | 101 | 0 | 1 | 522.93 |  |

## other

Coverage: 2282 rows, 2026-11-27T16:56:36.000Z → 2026-12-18T10:07:12.000Z, 20.7 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 57 | 0 | 0 | 86.97 | 17 | 0 | 0 | 0 | 0.000013837 | 0 | 1.50124e-7 | unset 57 | 40 | 12 |
| learn | 373 | 0 | 1 | 458.12 | 36 | 0 | 0 | 327 | 0 | 0 | 0 | unset 373 | 9 | 36 |
| sampler | 392 | 90 | 1 | 907.11 | 339 | 0 | 0 | 8 | 0 | 0 | 0 | unset 392 | 36 | 339 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 5 | 1 | 0 | 437.31 |  |
| easy | 621 | 9 | 0 | 930.30 |  |
| industry | 66 | 0 | 0 | 41.74 |  |
| location | 51 | 0 | 0 | 32.99 |  |
| scorer | 657 | 585 | 1 | 485.78 |  |
| worldUncertaintyIndex | 60 | 0 | 0 | 0.26 |  |

## rocket

Coverage: 3735 rows, 2026-11-27T17:02:08.000Z → 2026-12-18T09:34:34.000Z, 20.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 910 | 0 | 1 | 1329.89 | 29 | 0 | 0 | 855 | 0 | 0 | 0 | dry-run 855, fallback-no-table 1, unset 54 | 24 | 29 |
| sampler | 2405 | 102 | 7 | 3079.82 | 2280 | 0 | 0 | 29 | 0 | 0 | 0 | dry-run 2218, fallback-no-table 2, unset 185 | 86 | 2280 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 420 | 3 | 1 | 491.84 | none 2, samples 401 |

## sloth

Coverage: 6227 rows, 2026-11-27T17:03:58.000Z → 2026-12-18T10:46:34.000Z, 20.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 168 | 0 | 0 | 90.53 | 0 | 0 | 0 | 138 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 43, unset 10 | 30 | 0 |
| Forests | 1283 | 0 | 0 | 1125.50 | 420 | 0 | 0 | 857 | 0.0125143 | 0.0000167181 | 0.0000122253 | dry-run 58, fallback-ineligible 467, follow 689, unset 69 | 6 | 17 |
| IntelligentDesign | 191 | 0 | 1 | 410.82 | 66 | 0 | 0 | 0 | 0.0000710681 | 2.62138e-7 | 1.84557e-7 | dry-run 13, fallback-ineligible 112, follow 56, unset 10 | 124 | 40 |
| Lamarck | 340 | 0 | 0 | 297.73 | 25 | 0 | 0 | 308 | 0.000225586 | 7.50925e-7 | 7.57022e-7 | dry-run 34, fallback-ineligible 190, follow 87, unset 29 | 7 | 0 |
| Ockham | 259 | 0 | 1 | 214.95 | 62 | 0 | 0 | 195 | 0.000234483 | 7.07119e-7 | 0.00000103218 | dry-run 14, fallback-ineligible 106, follow 124, unset 15 | 1 | 4 |
| discovery | 193 | 0 | 0 | 171.38 | 0 | 0 | 53 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 53, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 728 | 18 | 4 | 991.03 | 664 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 33, unset 70 | 34 | 664 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 215 | 0 | 0 | 42.84 |  |
| exchange | 190 | 0 | 1 | 56.41 |  |
| fx | 197 | 0 | 0 | 69.97 |  |
| industry | 198 | 0 | 0 | 126.18 |  |
| location | 223 | 1 | 1 | 144.54 |  |
| team | 614 | 2 | 2 | 717.49 | none 8, samples 578 |
| team-ID | 192 | 0 | 0 | 134.10 |  |
| team-backprop | 191 | 0 | 0 | 31.49 |  |
| team-discovery | 193 | 0 | 0 | 75.36 | none 84 |
| team-forests | 201 | 0 | 0 | 0.83 |  |
| team-lamarck | 190 | 4 | 0 | 147.90 |  |
| team-ockham | 175 | 0 | 0 | 0.71 |  |
| team-terminal | 206 | 0 | 0 | 13.06 | samples 170 |
