# Producer return (producer-return-v1)

Generated: 2026-12-18T23:58:41.000Z | GRQ version: 1.2.198 | Window: 28 days | Half-life: 7 days

Coverage: 14010 rows, 2026-11-27T16:56:36.000Z → 2026-12-18T23:11:41.000Z, 21.3 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 5.40 | 0.585629 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-18T23:11:41.000Z | 2164 | 0.03 | 0.996773 |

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

Follow: eligible: 21.10446759259259 days of ledger coverage, 15 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 21.217442129629628 days of ledger coverage, 15 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 21.255358796296296 days of ledger coverage, 15 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 7 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 8 | 0 | 3719.66 | 0 |

Follow share in the after-window: 1188 of 1326 producer runs (89.6%)

## elephant

Coverage: 1433 rows, 2026-11-27T17:45:00.000Z → 2026-12-18T20:15:26.000Z, 21.1 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 115 | 0 | 0 | 68.16 | 0 | 0 | 0 | 81 | 0 | 0 | 0 | dry-run 112, unset 3 | 34 | 0 |
| Forests | 284 | 1 | 1 | 248.39 | 86 | 0 | 0 | 194 | 0.00244214 | 0.0000193312 | 0.000011364 | dry-run 272, unset 12 | 2 | 3 |
| IntelligentDesign | 94 | 0 | 0 | 218.01 | 56 | 0 | 0 | 0 | 0.000240849 | 4.41154e-7 | 9.92216e-7 | dry-run 89, unset 5 | 38 | 43 |
| Lamarck | 183 | 0 | 0 | 155.72 | 18 | 0 | 0 | 163 | 0.0000971091 | 8.73794e-7 | 6.63634e-7 | dry-run 172, unset 11 | 2 | 1 |
| Ockham | 80 | 0 | 0 | 64.13 | 8 | 0 | 0 | 71 | 0.0000182067 | 1.51958e-8 | 2.47227e-7 | dry-run 75, unset 5 | 1 | 1 |
| discovery | 94 | 0 | 0 | 81.89 | 0 | 0 | 27 | 0 | 0 | 0 | 0 | dry-run 84, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 90 | 90 | 0 | 10.42 |  |
| actualsValidation | 94 | 49 | 0 | 6.40 |  |
| fxDaily | 103 | 0 | 0 | 5.18 |  |
| quality | 96 | 13 | 1 | 80.22 | none 21 |
| snapshot | 97 | 0 | 0 | 23.27 | none 63, skipped 34 |
| validation | 103 | 0 | 1 | 532.62 |  |

## other

Coverage: 2342 rows, 2026-11-27T16:56:36.000Z → 2026-12-18T21:15:16.000Z, 21.2 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 59 | 0 | 0 | 90.79 | 17 | 0 | 0 | 0 | 0.000013837 | 0 | 1.39129e-7 | unset 59 | 42 | 12 |
| learn | 385 | 0 | 1 | 473.75 | 37 | 0 | 0 | 338 | 0 | 0 | 0 | unset 385 | 9 | 37 |
| sampler | 401 | 90 | 1 | 928.51 | 347 | 0 | 0 | 8 | 0 | 0 | 0 | unset 401 | 37 | 347 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 6 | 1 | 0 | 500.61 |  |
| easy | 645 | 9 | 0 | 964.91 |  |
| industry | 66 | 0 | 0 | 41.74 |  |
| location | 52 | 0 | 0 | 33.64 |  |
| scorer | 667 | 585 | 1 | 493.92 |  |
| worldUncertaintyIndex | 61 | 0 | 0 | 0.27 |  |

## rocket

Coverage: 3820 rows, 2026-11-27T17:02:08.000Z → 2026-12-18T22:15:15.000Z, 21.2 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 934 | 0 | 1 | 1364.93 | 29 | 0 | 0 | 879 | 0 | 0 | 0 | dry-run 879, fallback-no-table 1, unset 54 | 24 | 29 |
| sampler | 2459 | 102 | 7 | 3146.69 | 2333 | 0 | 0 | 30 | 0 | 0 | 0 | dry-run 2272, fallback-no-table 2, unset 185 | 86 | 2333 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 427 | 3 | 1 | 499.92 | none 2, samples 408 |

## sloth

Coverage: 6415 rows, 2026-11-27T17:03:58.000Z → 2026-12-18T23:11:41.000Z, 21.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 170 | 0 | 0 | 91.57 | 0 | 0 | 0 | 139 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 45, unset 10 | 31 | 0 |
| Forests | 1349 | 0 | 0 | 1181.46 | 456 | 0 | 0 | 887 | 0.0126932 | 0.0000152333 | 0.0000117871 | dry-run 58, fallback-ineligible 467, follow 755, unset 69 | 6 | 23 |
| IntelligentDesign | 196 | 0 | 1 | 422.62 | 68 | 0 | 0 | 0 | 0.0000710681 | 2.32908e-7 | 1.78409e-7 | dry-run 13, fallback-ineligible 112, follow 61, unset 10 | 127 | 42 |
| Lamarck | 352 | 0 | 0 | 307.77 | 25 | 0 | 0 | 320 | 0.000225586 | 6.31668e-7 | 7.20215e-7 | dry-run 34, fallback-ineligible 190, follow 99, unset 29 | 7 | 0 |
| Ockham | 269 | 0 | 1 | 223.83 | 69 | 0 | 0 | 198 | 0.000244159 | 7.52948e-7 | 0.00000102831 | dry-run 14, fallback-ineligible 106, follow 134, unset 15 | 1 | 4 |
| discovery | 197 | 0 | 0 | 172.08 | 0 | 0 | 57 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 57, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 731 | 18 | 4 | 994.85 | 667 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 36, unset 70 | 34 | 667 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 225 | 0 | 0 | 44.80 |  |
| exchange | 197 | 0 | 1 | 60.02 |  |
| fx | 200 | 0 | 0 | 70.88 |  |
| industry | 206 | 0 | 0 | 131.17 |  |
| location | 228 | 1 | 1 | 147.77 |  |
| team | 626 | 2 | 2 | 731.63 | none 8, samples 590 |
| team-ID | 198 | 0 | 0 | 138.57 |  |
| team-backprop | 199 | 0 | 0 | 32.97 |  |
| team-discovery | 201 | 0 | 0 | 79.25 | none 92 |
| team-forests | 207 | 0 | 0 | 0.85 |  |
| team-lamarck | 192 | 4 | 0 | 149.54 |  |
| team-ockham | 180 | 0 | 0 | 0.73 |  |
| team-terminal | 212 | 0 | 0 | 13.40 | samples 176 |
