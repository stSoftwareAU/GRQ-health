# Producer return (producer-return-v1)

Generated: 2026-12-24T20:50:43.000Z | GRQ version: 1.2.260 | Window: 28 days | Half-life: 7 days

Coverage: 18313 rows, 2026-11-27T16:56:36.000Z → 2026-12-24T20:24:55.000Z, 27.1 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 11.27 | 0.327499 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-24T19:04:34.000Z | 4772 | 0.07 | 0.992727 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 7 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 5 |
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
| Lamarck | 2 | 20 | 11 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 87 |
| Ockham | 1 | 10 | 15 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 21 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.11105324074074 days of ledger coverage, 21 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.056539351851853 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.08375 days of ledger coverage, 21 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 13 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6501.54 | 0 |

Follow share in the after-window: 2203 of 2342 producer runs (94.1%)

## elephant

Coverage: 1792 rows, 2026-11-27T17:45:00.000Z → 2026-12-24T20:24:55.000Z, 27.1 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 140 | 0 | 0 | 84.79 | 0 | 0 | 0 | 0 | 95 | 0 | 0 | 0 | dry-run 137, unset 3 | 45 | 0 |
| Forests | 355 | 1 | 1 | 311.21 | 118 | 113 | 0 | 0 | 233 | 0.00265181 | 0.0000116038 | 0.00000994337 | dry-run 343, unset 12 | 2 | 5 |
| IntelligentDesign | 120 | 0 | 1 | 280.77 | 64 | 14 | 0 | 0 | 0 | 0.000242288 | 2.33127e-7 | 5.64413e-7 | dry-run 115, unset 5 | 55 | 50 |
| Lamarck | 230 | 0 | 0 | 195.16 | 20 | 19 | 0 | 0 | 208 | 0.000112575 | 6.41324e-7 | 6.06474e-7 | dry-run 219, unset 11 | 2 | 1 |
| Ockham | 105 | 0 | 1 | 84.99 | 19 | 18 | 0 | 0 | 84 | 0.0000401172 | 6.26779e-7 | 5.43664e-7 | dry-run 100, unset 5 | 1 | 1 |
| discovery | 123 | 0 | 0 | 100.33 | 5 | 4 | 1 | 50 | 0 | 0.0000176973 | 7.72154e-7 | 4.9317e-7 | dry-run 113, unset 10 | 67 | 1 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 116 | 99 | 0 | 15.63 |  |
| actualsValidation | 111 | 49 | 0 | 8.62 |  |
| fxDaily | 123 | 0 | 0 | 6.65 |  |
| quality | 115 | 18 | 1 | 104.90 | none 26 |
| snapshot | 124 | 0 | 0 | 32.01 | none 63, samples 2, skipped 59 |
| validation | 130 | 0 | 2 | 687.54 |  |

## other

Coverage: 3185 rows, 2026-11-27T16:56:36.000Z → 2026-12-24T19:20:06.000Z, 27.1 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 74 | 1 | 0 | 111.13 | 18 | 5 | 0 | 0 | 0 | 0.000013837 | 0 | 7.79465e-8 | unset 74 | 55 | 13 |
| learn | 476 | 0 | 1 | 604.93 | 44 | 0 | 0 | 0 | 422 | 0 | 0 | 0 | unset 476 | 9 | 44 |
| sampler | 699 | 277 | 1 | 1195.12 | 455 | 63 | 0 | 0 | 11 | 1.15039e-7 | 2.39449e-10 | 1.60861e-10 | unset 699 | 43 | 392 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 9 | 3 | 0 | 640.62 |  |
| easy | 832 | 9 | 0 | 1230.18 |  |
| industry | 85 | 8 | 0 | 48.55 |  |
| location | 69 | 13 | 0 | 36.32 |  |
| scorer | 860 | 614 | 2 | 632.57 |  |
| worldUncertaintyIndex | 81 | 0 | 0 | 0.37 |  |

## rocket

Coverage: 4923 rows, 2026-11-27T17:02:08.000Z → 2026-12-24T18:23:33.000Z, 27.1 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1221 | 0 | 4 | 1768.61 | 34 | 0 | 0 | 0 | 1154 | 0 | 0 | 0 | dry-run 1166, fallback-no-table 1, unset 54 | 28 | 34 |
| sampler | 3155 | 102 | 14 | 4000.10 | 3016 | 260 | 0 | 0 | 35 | 0.0000371202 | 2.27933e-8 | 1.54099e-8 | dry-run 2968, fallback-no-table 2, unset 185 | 87 | 2756 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 547 | 3 | 2 | 639.87 | none 3, samples 526 |

## sloth

Coverage: 8413 rows, 2026-11-27T17:03:58.000Z → 2026-12-24T19:04:34.000Z, 27.1 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 215 | 0 | 0 | 116.74 | 0 | 0 | 0 | 0 | 178 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 90, unset 10 | 37 | 0 |
| Forests | 2006 | 39 | 5 | 1709.91 | 704 | 669 | 0 | 0 | 1252 | 0.0145136 | 0.00000923171 | 0.00000890107 | dry-run 58, fallback-ineligible 467, follow 1412, unset 69 | 6 | 35 |
| IntelligentDesign | 244 | 0 | 1 | 530.85 | 82 | 35 | 0 | 0 | 0 | 0.0000908501 | 2.07578e-7 | 1.87856e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 108, unset 10 | 161 | 47 |
| Lamarck | 420 | 0 | 0 | 364.14 | 27 | 27 | 0 | 0 | 386 | 0.000231822 | 3.8599e-7 | 5.36342e-7 | dry-run 34, fallback-ineligible 190, follow 167, unset 29 | 7 | 0 |
| Ockham | 383 | 0 | 2 | 320.98 | 122 | 111 | 0 | 0 | 258 | 0.000343027 | 9.03192e-7 | 9.8446e-7 | dry-run 14, fallback-ineligible 106, follow 248, unset 15 | 1 | 11 |
| discovery | 240 | 0 | 0 | 193.61 | 6 | 6 | 4 | 90 | 0 | 0.00000265948 | 8.76416e-8 | 4.52192e-8 | dry-run 12, fallback-ineligible 113, follow 100, unset 15 | 140 | 0 |
| discoveryReplay | 83 | 0 | 0 | 9.37 | 3 | 3 | 0 | 1 | 0 | 0.00000393295 | 0.00000269227 | 0.00000170524 | dry-run 14, fallback-ineligible 55, follow 4, unset 10 | 79 | 0 |
| sampler | 769 | 18 | 4 | 1042.22 | 705 | 14 | 0 | 0 | 25 | 0.00000540676 | 6.58854e-8 | 1.35683e-8 | dry-run 67, fallback-ineligible 558, follow 74, unset 70 | 34 | 691 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 302 | 0 | 2 | 59.08 |  |
| exchange | 256 | 0 | 1 | 86.68 |  |
| fx | 263 | 0 | 0 | 89.09 |  |
| industry | 273 | 0 | 0 | 174.29 |  |
| location | 304 | 1 | 1 | 197.14 |  |
| team | 805 | 2 | 4 | 938.87 | none 15, samples 756 |
| team-ID | 257 | 0 | 0 | 181.69 |  |
| team-backprop | 268 | 0 | 0 | 46.52 |  |
| team-discovery | 260 | 0 | 0 | 103.52 | none 151 |
| team-forests | 278 | 0 | 0 | 1.17 |  |
| team-lamarck | 248 | 4 | 1 | 195.16 |  |
| team-ockham | 267 | 0 | 0 | 1.14 |  |
| team-terminal | 272 | 0 | 0 | 16.82 | samples 225 |
