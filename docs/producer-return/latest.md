# Producer return (producer-return-v1)

Generated: 2026-12-26T11:27:52.000Z | GRQ version: 1.2.275 | Window: 28 days | Half-life: 7 days

Coverage: 19128 rows, 2026-11-28T11:29:11.000Z → 2026-12-26T10:23:54.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-28T11:29:11.000Z | 2026-12-13T14:17:31.000Z | 5720 | 12.88 | 0.279261 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 1.41 | 0.869597 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 0.62 | 0.940641 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-26T09:35:22.000Z | 205 | 0.08 | 0.992294 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 6 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 56 |
| Ockham | 1 | 10 | 10 |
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
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 59 |
| Ockham | 1 | 10 | 9 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 60 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.884976851851853 days of ledger coverage, 23 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.92096064814815 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.88400462962963 days of ledger coverage, 23 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1857 rows, 2026-11-28T11:49:20.000Z → 2026-12-26T09:03:42.000Z, 27.9 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 150 | 0 | 0 | 92.19 | 0 | 0 | 0 | 0 | 99 | 0 | 0 | 0 | dry-run 148, unset 2 | 51 | 0 |
| Forests | 365 | 11 | 0 | 316.44 | 123 | 118 | 0 | 0 | 231 | 0.00337428 | 0.0000822938 | 0.0000135261 | dry-run 361, unset 4 | 0 | 5 |
| IntelligentDesign | 128 | 0 | 1 | 297.91 | 70 | 15 | 0 | 0 | 0 | 0.000252482 | 0 | 5.52678e-7 | dry-run 125, unset 3 | 57 | 55 |
| Lamarck | 234 | 0 | 0 | 198.66 | 20 | 19 | 0 | 0 | 214 | 0.000112575 | 0 | 5.70597e-7 | dry-run 229, unset 5 | 0 | 1 |
| Ockham | 105 | 0 | 1 | 85.21 | 19 | 18 | 0 | 0 | 85 | 0.000076192 | 0.0000472799 | 0.00000136593 | dry-run 103, unset 2 | 0 | 1 |
| discovery | 129 | 0 | 0 | 110.13 | 11 | 9 | 2 | 51 | 0 | 0.0000229386 | 7.0015e-7 | 4.66135e-7 | dry-run 123, unset 6 | 65 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 120 | 95 | 0 | 16.44 |  |
| actualsValidation | 115 | 48 | 0 | 8.80 |  |
| fxDaily | 133 | 0 | 0 | 6.91 |  |
| quality | 115 | 16 | 0 | 98.26 | none 28 |
| snapshot | 129 | 0 | 0 | 35.89 | none 66, samples 4, skipped 59 |
| validation | 134 | 0 | 2 | 714.68 |  |

## other

Coverage: 3272 rows, 2026-11-28T11:38:06.000Z → 2026-12-26T10:23:54.000Z, 27.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 75 | 1 | 0 | 115.27 | 19 | 5 | 0 | 0 | 0 | 0.000013837 | n/a | 7.06236e-8 | unset 75 | 55 | 14 |
| learn | 484 | 0 | 0 | 620.52 | 48 | 0 | 0 | 0 | 435 | 0 | 0 | 0 | unset 484 | 0 | 48 |
| sampler | 727 | 277 | 1 | 1238.66 | 500 | 92 | 0 | 0 | 12 | 0.000133211 | 0.00000107519 | 1.83605e-7 | unset 727 | 25 | 408 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 9 | 3 | 0 | 560.23 |  |
| easy | 862 | 9 | 0 | 1270.87 |  |
| industry | 85 | 8 | 0 | 48.68 |  |
| location | 67 | 13 | 0 | 35.07 |  |
| scorer | 887 | 593 | 2 | 656.12 |  |
| worldUncertaintyIndex | 76 | 0 | 0 | 0.40 |  |

## rocket

Coverage: 5093 rows, 2026-11-28T11:29:11.000Z → 2026-12-26T09:35:22.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1289 | 0 | 4 | 1860.39 | 45 | 0 | 0 | 0 | 1230 | 0 | 0 | 0 | dry-run 1261, fallback-no-table 1, unset 27 | 8 | 45 |
| sampler | 3238 | 102 | 14 | 4096.20 | 3179 | 365 | 0 | 0 | 38 | 0.000638905 | 0.000006273 | 2.75123e-7 | dry-run 3150, fallback-no-table 2, unset 86 | 4 | 2814 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 566 | 3 | 2 | 662.30 | none 3, samples 558 |

## sloth

Coverage: 8906 rows, 2026-11-28T11:39:55.000Z → 2026-12-26T08:52:53.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 217 | 0 | 0 | 117.00 | 0 | 0 | 0 | 0 | 181 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 99, unset 3 | 36 | 0 |
| Forests | 2168 | 186 | 5 | 1746.35 | 721 | 685 | 0 | 0 | 1260 | 0.0281981 | 0.000115411 | 0.0000200578 | dry-run 58, fallback-ineligible 467, follow 1606, unset 37 | 0 | 36 |
| IntelligentDesign | 256 | 0 | 1 | 557.82 | 92 | 37 | 0 | 0 | 0 | 0.000100298 | 4.23902e-7 | 1.98858e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 124, unset 6 | 163 | 55 |
| Lamarck | 431 | 0 | 0 | 369.20 | 27 | 27 | 0 | 0 | 404 | 0.000210332 | 0 | 4.76802e-7 | dry-run 34, fallback-ineligible 190, follow 195, unset 12 | 0 | 0 |
| Ockham | 406 | 0 | 2 | 339.58 | 125 | 112 | 0 | 0 | 279 | 0.000326284 | 0.00000525879 | 9.3526e-7 | dry-run 14, fallback-ineligible 106, follow 277, unset 9 | 0 | 13 |
| discovery | 245 | 0 | 0 | 202.49 | 10 | 8 | 7 | 90 | 0 | 0.00000715324 | 0 | 9.54165e-8 | dry-run 12, fallback-ineligible 113, follow 112, unset 8 | 138 | 2 |
| discoveryReplay | 149 | 0 | 0 | 27.41 | 27 | 20 | 31 | 15 | 1 | 0.000410201 | 0.0000132561 | 0.000020114 | dry-run 14, fallback-ineligible 55, follow 74, unset 6 | 75 | 7 |
| sampler | 742 | 18 | 4 | 1005.03 | 710 | 21 | 0 | 0 | 25 | 0.0000611798 | 0 | 1.68432e-7 | dry-run 67, fallback-ineligible 558, follow 86, unset 31 | 2 | 689 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 320 | 0 | 2 | 62.33 |  |
| exchange | 264 | 0 | 1 | 91.19 |  |
| fx | 279 | 0 | 0 | 92.05 |  |
| industry | 285 | 0 | 0 | 182.07 |  |
| location | 312 | 1 | 1 | 202.33 |  |
| team | 850 | 2 | 4 | 989.51 | none 14, samples 816 |
| team-ID | 279 | 0 | 0 | 198.95 |  |
| team-backprop | 290 | 0 | 0 | 52.52 |  |
| team-discovery | 278 | 0 | 0 | 111.77 | island 1, no-candidate 3, none 171 |
| team-forests | 296 | 0 | 0 | 1.28 |  |
| team-lamarck | 269 | 4 | 1 | 212.05 |  |
| team-ockham | 278 | 0 | 0 | 1.19 |  |
| team-terminal | 292 | 0 | 0 | 18.17 | samples 243 |
