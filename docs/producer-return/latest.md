# Producer return (producer-return-v1)

Generated: 2027-01-02T07:49:08.000Z | GRQ version: 1.2.343 | Window: 28 days | Half-life: 7 days

Coverage: 19983 rows, 2026-12-05T07:49:47.000Z → 2027-01-02T06:42:40.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-05T07:49:47.000Z | 2026-12-13T14:17:31.000Z | 3109 | 19.73 | 0.141747 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 8.26 | 0.441388 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 7.47 | 0.477448 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2027-01-02T06:42:40.000Z | 3523 | 0.05 | 0.99544 |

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
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 45 |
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
| Lamarck | 2 | 20 | 15 |
| Backprop | 1 | 10 | 7 |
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

Follow: eligible: 27.865358796296295 days of ledger coverage, 30 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.93460648148148 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.95202546296296 days of ledger coverage, 30 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1725 rows, 2026-12-05T09:28:37.000Z → 2027-01-02T06:14:44.000Z, 27.9 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 136 | 0 | 0 | 85.60 | 0 | 0 | 0 | 0 | 87 | 0 | 0 | 0 | dry-run 136 | 49 | 0 |
| Forests | 348 | 11 | 0 | 312.78 | 142 | 135 | 0 | 0 | 195 | 0.00358402 | 0.0000183381 | 0.0000148599 | dry-run 348 | 0 | 7 |
| IntelligentDesign | 122 | 0 | 1 | 270.96 | 73 | 22 | 0 | 0 | 0 | 0.000341326 | 0.00000293678 | 0.00000132331 | dry-run 122 | 48 | 51 |
| Lamarck | 215 | 0 | 0 | 186.96 | 27 | 27 | 0 | 0 | 188 | 0.000268556 | 0.00000347259 | 0.00000214885 | dry-run 215 | 0 | 0 |
| Ockham | 105 | 0 | 1 | 88.12 | 30 | 29 | 0 | 0 | 74 | 0.000217018 | 0.00000781769 | 0.00000453777 | dry-run 105 | 0 | 1 |
| discovery | 111 | 1 | 0 | 96.98 | 12 | 10 | 6 | 53 | 0 | 0.000024955 | 1.98881e-7 | 2.88766e-7 | dry-run 111 | 39 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 105 | 59 | 0 | 16.58 |  |
| actualsValidation | 100 | 13 | 0 | 8.89 |  |
| fxDaily | 133 | 0 | 0 | 7.14 |  |
| quality | 97 | 30 | 0 | 107.97 | none 23 |
| snapshot | 125 | 1 | 0 | 49.66 | no-candidate 7, none 51, samples 6, skipped 60 |
| validation | 128 | 0 | 1 | 737.25 |  |

## other

Coverage: 3377 rows, 2026-12-05T08:00:17.000Z → 2027-01-02T06:10:05.000Z, 27.9 days, hosts: GRQ-11, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 54 | 1 | 0 | 85.55 | 17 | 5 | 0 | 0 | 0 | 0.0000376649 | 0.00000196683 | 9.39495e-7 | unset 54 | 36 | 12 |
| learn | 483 | 5 | 0 | 623.35 | 47 | 0 | 0 | 0 | 430 | 0 | 0 | 0 | unset 483 | 0 | 47 |
| sampler | 857 | 247 | 1 | 1338.48 | 604 | 332 | 0 | 0 | 11 | 0.00134628 | 0.00000263546 | 0.00000169312 | unset 857 | 33 | 272 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 12 | 4 | 1 | 658.21 |  |
| easy | 908 | 54 | 0 | 1263.66 |  |
| industry | 67 | 11 | 0 | 36.20 |  |
| location | 60 | 13 | 0 | 30.57 |  |
| scorer | 877 | 394 | 1 | 652.37 |  |
| worldUncertaintyIndex | 59 | 0 | 0 | 0.46 |  |

## rocket

Coverage: 5342 rows, 2026-12-05T07:49:47.000Z → 2027-01-02T06:15:37.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1386 | 41 | 3 | 1832.68 | 77 | 0 | 0 | 0 | 1257 | 0 | 0 | 0 | dry-run 1385, fallback-no-table 1 | 6 | 77 |
| sampler | 3355 | 134 | 10 | 4130.95 | 3253 | 1136 | 0 | 0 | 26 | 0.00452114 | 0.00000386477 | 0.0000021144 | dry-run 3354, fallback-no-table 1 | 4 | 2117 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 601 | 58 | 1 | 663.37 | none 6, samples 536 |

## sloth

Coverage: 9539 rows, 2026-12-05T07:51:45.000Z → 2027-01-02T06:42:40.000Z, 28.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 220 | 1 | 0 | 117.48 | 2 | 2 | 0 | 0 | 183 | 0.0000320226 | 9.26132e-7 | 5.3153e-7 | fallback-ineligible 62, follow 158 | 34 | 0 |
| Forests | 2361 | 188 | 5 | 1924.31 | 1003 | 951 | 0 | 0 | 1171 | 0.0337534 | 0.0000259578 | 0.000021552 | fallback-ineligible 276, follow 2085 | 0 | 52 |
| IntelligentDesign | 269 | 2 | 0 | 526.38 | 111 | 52 | 0 | 0 | 0 | 0.000277325 | 0.00000188136 | 9.87454e-7 | fallback-ineligible 66, fallback-no-table 1, follow 202 | 156 | 59 |
| Lamarck | 410 | 0 | 0 | 344.33 | 63 | 62 | 0 | 0 | 347 | 0.000608395 | 0.00000518224 | 0.00000311104 | fallback-ineligible 106, follow 304 | 0 | 1 |
| Ockham | 455 | 0 | 1 | 382.25 | 153 | 142 | 0 | 0 | 301 | 0.000949729 | 0.00000746799 | 0.00000419033 | fallback-ineligible 65, follow 390 | 0 | 11 |
| discovery | 231 | 2 | 0 | 201.96 | 28 | 26 | 20 | 91 | 0 | 0.0000895666 | 0.00000100289 | 7.7093e-7 | fallback-ineligible 59, follow 172 | 90 | 2 |
| discoveryReplay | 447 | 15 | 0 | 59.37 | 75 | 65 | 336 | 15 | 1 | 0.000607418 | 0.00000583407 | 0.00000835048 | fallback-ineligible 6, follow 441 | 6 | 10 |
| sampler | 492 | 19 | 1 | 666.56 | 477 | 85 | 0 | 0 | 8 | 0.000333253 | 0.00000322007 | 0.00000153501 | fallback-ineligible 330, follow 162 | 2 | 392 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 352 | 0 | 2 | 74.29 |  |
| exchange | 295 | 0 | 0 | 112.80 |  |
| fx | 297 | 2 | 0 | 92.54 |  |
| industry | 328 | 2 | 0 | 209.76 |  |
| location | 341 | 8 | 1 | 218.55 |  |
| team | 900 | 57 | 2 | 1000.89 | none 18, samples 802 |
| team-ID | 293 | 4 | 0 | 207.64 |  |
| team-backprop | 328 | 0 | 0 | 63.16 |  |
| team-discovery | 291 | 2 | 1 | 120.63 | island 3, no-candidate 7, none 247 |
| team-forests | 304 | 0 | 0 | 1.37 |  |
| team-lamarck | 290 | 9 | 1 | 231.97 |  |
| team-ockham | 318 | 1 | 0 | 1.44 |  |
| team-terminal | 317 | 2 | 0 | 22.28 | samples 265 |
