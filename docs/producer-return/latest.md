# Producer return (producer-return-v1)

Generated: 2026-12-29T02:41:30.000Z | GRQ version: 1.2.304 | Window: 28 days | Half-life: 7 days

Coverage: 19407 rows, 2026-12-01T02:44:37.000Z → 2026-12-29T02:34:23.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-01T02:44:37.000Z | 2026-12-13T14:17:31.000Z | 4724 | 15.52 | 0.215138 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 4.05 | 0.669923 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 3.25 | 0.724654 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-29T01:30:16.000Z | 1483 | 0.05 | 0.995114 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 6 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 49 |
| Ockham | 1 | 10 | 15 |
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
| sampler | 5 | 50 | 7 |
| discovery | 1 | 10 | 8 |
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
| Forests | 4 | 40 | 62 |
| Ockham | 1 | 10 | 15 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 43 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.83425925925926 days of ledger coverage, 26 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.823483796296298 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.98434027777778 days of ledger coverage, 26 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1807 rows, 2026-12-01T02:52:08.000Z → 2026-12-28T22:53:28.000Z, 27.8 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 145 | 0 | 0 | 88.80 | 0 | 0 | 0 | 0 | 96 | 0 | 0 | 0 | dry-run 145 | 49 | 0 |
| Forests | 353 | 11 | 0 | 309.74 | 130 | 124 | 0 | 0 | 212 | 0.00373736 | 0.0000335937 | 0.0000157155 | dry-run 353 | 0 | 6 |
| IntelligentDesign | 125 | 0 | 1 | 285.71 | 71 | 17 | 0 | 0 | 0 | 0.000283944 | 0.00000371061 | 8.32003e-7 | dry-run 125 | 53 | 54 |
| Lamarck | 229 | 0 | 0 | 195.27 | 18 | 18 | 0 | 0 | 211 | 0.000173328 | 0.00000331635 | 0.00000119943 | dry-run 229 | 0 | 0 |
| Ockham | 110 | 0 | 1 | 90.34 | 28 | 27 | 0 | 0 | 81 | 0.000180434 | 0.0000142467 | 0.0000038303 | dry-run 110 | 0 | 1 |
| discovery | 121 | 0 | 0 | 103.15 | 12 | 10 | 3 | 52 | 0 | 0.000024955 | 4.48366e-7 | 4.40181e-7 | dry-run 121 | 54 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 115 | 81 | 0 | 16.70 |  |
| actualsValidation | 108 | 36 | 0 | 8.80 |  |
| fxDaily | 125 | 0 | 0 | 6.68 |  |
| quality | 112 | 24 | 0 | 108.04 | none 27 |
| snapshot | 135 | 0 | 0 | 46.41 | no-candidate 2, none 68, samples 6, skipped 59 |
| validation | 129 | 0 | 1 | 709.35 |  |

## other

Coverage: 3299 rows, 2026-12-01T02:44:37.000Z → 2026-12-29T01:09:06.000Z, 27.9 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 65 | 1 | 0 | 104.95 | 18 | 3 | 0 | 0 | 0 | 0.0000100374 | 4.80945e-7 | 1.1244e-7 | unset 65 | 46 | 15 |
| learn | 495 | 0 | 0 | 626.93 | 53 | 0 | 0 | 0 | 441 | 0 | 0 | 0 | unset 495 | 0 | 53 |
| sampler | 778 | 277 | 1 | 1268.19 | 547 | 199 | 0 | 0 | 13 | 0.000810875 | 0.00000358798 | 0.00000114239 | unset 778 | 28 | 348 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 10 | 3 | 0 | 626.18 |  |
| easy | 867 | 9 | 0 | 1271.08 |  |
| industry | 77 | 8 | 0 | 43.74 |  |
| location | 66 | 13 | 0 | 34.42 |  |
| scorer | 869 | 513 | 1 | 651.67 |  |
| worldUncertaintyIndex | 72 | 0 | 0 | 0.45 |  |

## rocket

Coverage: 5144 rows, 2026-12-01T02:44:37.000Z → 2026-12-28T22:30:26.000Z, 27.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1320 | 0 | 3 | 1850.99 | 59 | 0 | 0 | 0 | 1248 | 0 | 0 | 0 | dry-run 1319, fallback-no-table 1 | 8 | 59 |
| sampler | 3262 | 101 | 11 | 4094.92 | 3212 | 673 | 0 | 0 | 33 | 0.00280996 | 0.0000056231 | 0.00000132856 | dry-run 3261, fallback-no-table 1 | 4 | 2539 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 562 | 1 | 1 | 660.62 | none 4, samples 556 |

## sloth

Coverage: 9157 rows, 2026-12-01T02:56:56.000Z → 2026-12-29T02:34:23.000Z, 28.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 212 | 0 | 0 | 114.73 | 0 | 0 | 0 | 0 | 174 | 0 | 0 | 0 | fallback-ineligible 95, follow 117 | 38 | 0 |
| Forests | 2244 | 186 | 5 | 1814.85 | 836 | 800 | 0 | 0 | 1221 | 0.0318309 | 0.0000400331 | 0.0000219289 | fallback-ineligible 445, follow 1799 | 0 | 36 |
| IntelligentDesign | 269 | 0 | 0 | 562.41 | 101 | 44 | 0 | 0 | 0 | 0.00018619 | 0.00000191309 | 5.47432e-7 | fallback-ineligible 109, fallback-no-table 1, follow 159 | 168 | 57 |
| Lamarck | 418 | 0 | 0 | 351.37 | 33 | 33 | 0 | 0 | 385 | 0.00038433 | 0.00000648841 | 0.00000181013 | fallback-ineligible 184, follow 234 | 0 | 0 |
| Ockham | 422 | 0 | 2 | 353.63 | 136 | 124 | 0 | 0 | 284 | 0.000762368 | 0.0000145237 | 0.00000352971 | fallback-ineligible 104, follow 318 | 0 | 12 |
| discovery | 244 | 0 | 0 | 207.06 | 17 | 15 | 16 | 91 | 0 | 0.0000724595 | 0.00000188755 | 8.50921e-7 | fallback-ineligible 107, follow 137 | 120 | 2 |
| discoveryReplay | 286 | 0 | 0 | 37.55 | 46 | 39 | 176 | 15 | 1 | 0.000509308 | 0.00000903994 | 0.0000144132 | fallback-ineligible 48, follow 238 | 48 | 7 |
| sampler | 647 | 18 | 1 | 875.44 | 623 | 48 | 0 | 0 | 20 | 0.000154894 | 0.00000298205 | 5.35156e-7 | fallback-ineligible 533, follow 114 | 2 | 575 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 336 | 0 | 2 | 65.06 |  |
| exchange | 281 | 0 | 0 | 102.16 |  |
| fx | 281 | 0 | 0 | 90.61 |  |
| industry | 302 | 0 | 0 | 193.61 |  |
| location | 315 | 1 | 1 | 204.35 |  |
| team | 852 | 0 | 2 | 991.34 | none 17, samples 817 |
| team-ID | 277 | 0 | 0 | 201.33 |  |
| team-backprop | 316 | 0 | 0 | 58.63 |  |
| team-discovery | 277 | 0 | 1 | 115.41 | island 1, no-candidate 4, none 206 |
| team-forests | 298 | 0 | 0 | 1.31 |  |
| team-lamarck | 283 | 4 | 1 | 225.17 |  |
| team-ockham | 289 | 0 | 0 | 1.27 |  |
| team-terminal | 308 | 0 | 0 | 19.84 | samples 261 |
