# Producer return (producer-return-v1)

Generated: 2027-01-02T01:25:23.000Z | GRQ version: 1.2.341 | Window: 28 days | Half-life: 7 days

Coverage: 19964 rows, 2026-12-05T01:32:14.000Z → 2027-01-01T23:55:06.000Z, 27.9 days, hosts: GRQ-10, GRQ-11, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-05T01:32:14.000Z | 2026-12-13T14:17:31.000Z | 3213 | 19.46 | 0.145537 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 7.99 | 0.45319 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 7.20 | 0.490215 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2027-01-01T23:34:51.000Z | 3392 | 0.08 | 0.992428 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 5 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 10 |
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 46 |
| Ockham | 1 | 10 | 17 |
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
| sampler | 5 | 50 | 10 |
| discovery | 1 | 10 | 8 |
| team | 1 | 10 | 10 |
| team-ID | 1 | 10 | 10 |
| team-discovery | 1 | 10 | 10 |
| team-terminal | 1 | 10 | 10 |
| team-lamarck | 1 | 10 | 10 |
| team-backprop | 1 | 10 | 10 |
| team-forests | 1 | 10 | 10 |
| team-ockham | 1 | 10 | 10 |
| IntelligentDesign | 1 | 10 | 9 |
| Lamarck | 2 | 20 | 14 |
| Backprop | 1 | 10 | 8 |
| Forests | 4 | 40 | 65 |
| Ockham | 1 | 10 | 17 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 29 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.646400462962962 days of ledger coverage, 30 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.903969907407408 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.9321875 days of ledger coverage, 30 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1729 rows, 2026-12-05T01:47:24.000Z → 2027-01-01T17:18:13.000Z, 27.6 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 137 | 0 | 0 | 85.49 | 0 | 0 | 0 | 0 | 88 | 0 | 0 | 0 | dry-run 137 | 49 | 0 |
| Forests | 344 | 11 | 0 | 308.63 | 138 | 131 | 0 | 0 | 195 | 0.00354163 | 0.0000192426 | 0.0000150941 | dry-run 344 | 0 | 7 |
| IntelligentDesign | 123 | 0 | 1 | 277.27 | 73 | 21 | 0 | 0 | 0 | 0.000327868 | 0.00000276432 | 0.00000120659 | dry-run 123 | 49 | 52 |
| Lamarck | 214 | 0 | 0 | 185.71 | 24 | 24 | 0 | 0 | 190 | 0.000245491 | 0.00000326332 | 0.00000196068 | dry-run 214 | 0 | 0 |
| Ockham | 104 | 0 | 1 | 87.20 | 30 | 29 | 0 | 0 | 73 | 0.000217018 | 0.00000811867 | 0.0000045769 | dry-run 104 | 0 | 1 |
| discovery | 111 | 1 | 0 | 95.77 | 12 | 10 | 6 | 53 | 0 | 0.000024955 | 2.13369e-7 | 3.03757e-7 | dry-run 111 | 39 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 106 | 61 | 0 | 17.26 |  |
| actualsValidation | 102 | 15 | 0 | 8.91 |  |
| fxDaily | 133 | 0 | 0 | 7.14 |  |
| quality | 98 | 30 | 0 | 107.98 | none 23 |
| snapshot | 127 | 1 | 0 | 50.02 | no-candidate 7, none 53, samples 6, skipped 60 |
| validation | 130 | 0 | 1 | 748.66 |  |

## other

Coverage: 3360 rows, 2026-12-05T01:45:06.000Z → 2027-01-01T23:55:06.000Z, 27.9 days, hosts: GRQ-11, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 54 | 1 | 0 | 85.31 | 16 | 4 | 0 | 0 | 0 | 0.0000302105 | 0.0000016912 | 7.63228e-7 | unset 54 | 37 | 12 |
| learn | 481 | 5 | 0 | 621.74 | 47 | 0 | 0 | 0 | 428 | 0 | 0 | 0 | unset 481 | 0 | 47 |
| sampler | 847 | 251 | 1 | 1334.64 | 595 | 320 | 0 | 0 | 10 | 0.00132879 | 0.00000274513 | 0.0000017017 | unset 847 | 33 | 275 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 11 | 4 | 1 | 615.77 |  |
| easy | 910 | 54 | 0 | 1267.60 |  |
| industry | 67 | 11 | 0 | 36.20 |  |
| location | 59 | 13 | 0 | 29.90 |  |
| scorer | 872 | 401 | 1 | 650.74 |  |
| worldUncertaintyIndex | 59 | 0 | 0 | 0.46 |  |

## rocket

Coverage: 5339 rows, 2026-12-05T01:35:00.000Z → 2027-01-01T23:16:43.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1388 | 40 | 3 | 1838.12 | 75 | 0 | 0 | 0 | 1262 | 0 | 0 | 0 | dry-run 1387, fallback-no-table 1 | 6 | 75 |
| sampler | 3350 | 135 | 10 | 4122.84 | 3248 | 1104 | 0 | 0 | 26 | 0.00446026 | 0.00000396496 | 0.00000209599 | dry-run 3349, fallback-no-table 1 | 4 | 2144 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 601 | 58 | 1 | 661.07 | none 6, samples 536 |

## sloth

Coverage: 9536 rows, 2026-12-05T01:32:14.000Z → 2027-01-01T23:54:35.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 219 | 0 | 0 | 116.65 | 2 | 2 | 0 | 0 | 183 | 0.0000320226 | 9.62449e-7 | 5.35698e-7 | fallback-ineligible 63, follow 156 | 34 | 0 |
| Forests | 2363 | 187 | 5 | 1925.78 | 997 | 946 | 0 | 0 | 1179 | 0.0336672 | 0.0000261735 | 0.0000215308 | fallback-ineligible 286, follow 2077 | 0 | 51 |
| IntelligentDesign | 270 | 2 | 0 | 531.75 | 109 | 52 | 0 | 0 | 0 | 0.000277325 | 0.00000191832 | 9.79471e-7 | fallback-ineligible 69, fallback-no-table 1, follow 200 | 159 | 57 |
| Lamarck | 407 | 0 | 0 | 341.70 | 59 | 59 | 0 | 0 | 348 | 0.000587272 | 0.00000533601 | 0.00000306503 | fallback-ineligible 111, follow 296 | 0 | 0 |
| Ockham | 457 | 0 | 1 | 383.78 | 153 | 142 | 0 | 0 | 303 | 0.000949729 | 0.00000761268 | 0.00000417049 | fallback-ineligible 69, follow 388 | 0 | 11 |
| discovery | 231 | 2 | 0 | 200.96 | 28 | 26 | 19 | 91 | 0 | 0.0000895666 | 0.0000010435 | 7.87358e-7 | fallback-ineligible 61, follow 170 | 91 | 2 |
| discoveryReplay | 436 | 13 | 0 | 57.05 | 70 | 60 | 327 | 15 | 1 | 0.00058595 | 0.00000570163 | 0.00000844677 | fallback-ineligible 10, follow 426 | 10 | 10 |
| sampler | 501 | 20 | 1 | 677.25 | 486 | 80 | 0 | 0 | 8 | 0.000331059 | 0.00000343237 | 0.00000152905 | fallback-ineligible 344, follow 157 | 2 | 406 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 356 | 0 | 2 | 74.89 |  |
| exchange | 293 | 0 | 0 | 111.94 |  |
| fx | 298 | 2 | 0 | 92.93 |  |
| industry | 329 | 2 | 0 | 210.41 |  |
| location | 342 | 8 | 1 | 219.16 |  |
| team | 898 | 57 | 2 | 994.39 | none 17, samples 801 |
| team-ID | 292 | 4 | 0 | 208.49 |  |
| team-backprop | 328 | 0 | 0 | 63.18 |  |
| team-discovery | 288 | 2 | 1 | 119.10 | island 2, no-candidate 7, none 245 |
| team-forests | 306 | 0 | 0 | 1.38 |  |
| team-lamarck | 286 | 8 | 1 | 228.76 |  |
| team-ockham | 319 | 0 | 0 | 1.43 |  |
| team-terminal | 317 | 1 | 0 | 22.32 | samples 266 |
