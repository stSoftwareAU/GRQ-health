# Producer return (producer-return-v1)

Generated: 2027-01-01T05:45:12.000Z | GRQ version: 1.2.330 | Window: 28 days | Half-life: 7 days

Coverage: 19854 rows, 2026-12-04T05:46:59.000Z → 2027-01-01T04:45:33.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-04T05:46:59.000Z | 2026-12-13T14:17:31.000Z | 3538 | 18.64 | 0.157841 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 7.17 | 0.491503 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 6.38 | 0.531657 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2027-01-01T04:45:33.000Z | 2995 | 0.04 | 0.995907 |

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
| sampler | 5 | 50 | 9 |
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
| Lamarck | 2 | 20 | 14 |
| Backprop | 1 | 10 | 8 |
| Forests | 4 | 40 | 64 |
| Ockham | 1 | 10 | 18 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 31 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.9475 days of ledger coverage, 29 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.86508101851852 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.886550925925928 days of ledger coverage, 29 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1739 rows, 2026-12-04T06:01:09.000Z → 2027-01-01T04:45:33.000Z, 27.9 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 136 | 0 | 0 | 86.35 | 0 | 0 | 0 | 0 | 83 | 0 | 0 | 0 | dry-run 136 | 53 | 0 |
| Forests | 347 | 11 | 0 | 309.47 | 131 | 126 | 0 | 0 | 205 | 0.00350477 | 0.0000224544 | 0.0000157116 | dry-run 347 | 0 | 5 |
| IntelligentDesign | 123 | 0 | 1 | 279.58 | 71 | 21 | 0 | 0 | 0 | 0.000327868 | 0.00000297207 | 0.00000118782 | dry-run 123 | 51 | 50 |
| Lamarck | 220 | 0 | 0 | 190.33 | 24 | 24 | 0 | 0 | 196 | 0.000245185 | 0.00000357066 | 0.00000195812 | dry-run 220 | 0 | 0 |
| Ockham | 107 | 0 | 1 | 88.95 | 30 | 29 | 0 | 0 | 76 | 0.000217018 | 0.00000939855 | 0.00000467822 | dry-run 107 | 0 | 1 |
| discovery | 117 | 1 | 0 | 102.47 | 12 | 10 | 6 | 53 | 0 | 0.000024955 | 2.13369e-7 | 3.05641e-7 | dry-run 117 | 45 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 102 | 61 | 0 | 16.08 |  |
| actualsValidation | 100 | 20 | 0 | 8.67 |  |
| fxDaily | 127 | 0 | 0 | 6.85 |  |
| quality | 105 | 30 | 0 | 114.21 | none 24 |
| snapshot | 128 | 1 | 0 | 46.93 | no-candidate 6, none 55, samples 6, skipped 60 |
| validation | 127 | 0 | 1 | 727.31 |  |

## other

Coverage: 3347 rows, 2026-12-04T05:58:13.000Z → 2027-01-01T01:42:35.000Z, 27.8 days, hosts: GRQ-11, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 52 | 1 | 0 | 82.34 | 14 | 3 | 0 | 0 | 0 | 0.0000119917 | 8.05035e-7 | 3.12536e-7 | unset 52 | 37 | 11 |
| learn | 482 | 5 | 0 | 622.23 | 46 | 0 | 0 | 0 | 430 | 0 | 0 | 0 | unset 482 | 0 | 46 |
| sampler | 835 | 270 | 1 | 1316.76 | 585 | 295 | 0 | 0 | 11 | 0.0012654 | 0.00000295847 | 0.00000167445 | unset 835 | 31 | 290 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 11 | 4 | 1 | 615.77 |  |
| easy | 904 | 54 | 0 | 1260.04 |  |
| industry | 65 | 11 | 0 | 35.07 |  |
| location | 60 | 13 | 0 | 30.55 |  |
| scorer | 876 | 424 | 1 | 653.40 |  |
| worldUncertaintyIndex | 62 | 0 | 0 | 0.47 |  |

## rocket

Coverage: 5327 rows, 2026-12-04T05:58:12.000Z → 2027-01-01T02:43:55.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1386 | 40 | 3 | 1849.01 | 75 | 0 | 0 | 0 | 1259 | 0 | 0 | 0 | dry-run 1385, fallback-no-table 1 | 7 | 75 |
| sampler | 3335 | 158 | 11 | 4099.90 | 3229 | 1016 | 0 | 0 | 29 | 0.00427827 | 0.00000432799 | 0.00000204519 | dry-run 3334, fallback-no-table 1 | 4 | 2213 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 606 | 58 | 1 | 663.16 | none 4, samples 543 |

## sloth

Coverage: 9441 rows, 2026-12-04T05:46:59.000Z → 2027-01-01T03:03:37.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 217 | 0 | 0 | 118.83 | 2 | 2 | 0 | 0 | 175 | 0.0000320226 | 0.00000114893 | 5.54813e-7 | fallback-ineligible 73, follow 144 | 40 | 0 |
| Forests | 2343 | 186 | 5 | 1909.69 | 969 | 926 | 0 | 0 | 1187 | 0.0335027 | 0.000028075 | 0.0000218581 | fallback-ineligible 319, follow 2024 | 0 | 43 |
| IntelligentDesign | 263 | 2 | 0 | 525.40 | 103 | 47 | 0 | 0 | 0 | 0.000250208 | 0.00000209167 | 9.12979e-7 | fallback-ineligible 77, fallback-no-table 1, follow 185 | 158 | 56 |
| Lamarck | 412 | 0 | 0 | 346.00 | 60 | 60 | 0 | 0 | 352 | 0.00058897 | 0.00000577294 | 0.00000306093 | fallback-ineligible 124, follow 288 | 0 | 0 |
| Ockham | 440 | 0 | 2 | 368.69 | 153 | 142 | 0 | 0 | 285 | 0.000949729 | 0.00000965721 | 0.00000447076 | fallback-ineligible 77, follow 363 | 0 | 11 |
| discovery | 230 | 2 | 0 | 197.44 | 27 | 25 | 18 | 91 | 0 | 0.0000895608 | 0.00000118042 | 8.38963e-7 | fallback-ineligible 66, follow 164 | 92 | 2 |
| discoveryReplay | 408 | 11 | 0 | 52.25 | 66 | 56 | 300 | 15 | 1 | 0.000585515 | 0.00000652634 | 0.00000963929 | fallback-ineligible 15, follow 393 | 15 | 10 |
| sampler | 529 | 21 | 1 | 713.21 | 511 | 71 | 0 | 0 | 11 | 0.000277762 | 0.00000335185 | 0.00000124801 | fallback-ineligible 384, follow 145 | 2 | 440 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 347 | 0 | 2 | 71.23 |  |
| exchange | 285 | 0 | 0 | 108.41 |  |
| fx | 293 | 2 | 0 | 91.56 |  |
| industry | 332 | 2 | 0 | 211.98 |  |
| location | 337 | 8 | 1 | 215.85 |  |
| team | 895 | 57 | 2 | 987.42 | none 14, samples 802 |
| team-ID | 293 | 4 | 0 | 211.30 |  |
| team-backprop | 325 | 0 | 0 | 61.55 |  |
| team-discovery | 280 | 2 | 1 | 116.29 | island 2, no-candidate 7, none 230 |
| team-forests | 306 | 0 | 0 | 1.37 |  |
| team-lamarck | 281 | 8 | 1 | 224.81 |  |
| team-ockham | 313 | 0 | 0 | 1.40 |  |
| team-terminal | 312 | 1 | 0 | 21.14 | samples 261 |
