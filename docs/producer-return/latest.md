# Producer return (producer-return-v1)

Generated: 2027-01-01T11:59:34.000Z | GRQ version: 1.2.337 | Window: 28 days | Half-life: 7 days

Coverage: 19924 rows, 2026-12-04T12:00:08.000Z → 2027-01-01T11:32:55.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-04T12:00:08.000Z | 2026-12-13T14:17:31.000Z | 3439 | 18.90 | 0.153829 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 7.43 | 0.479011 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 6.64 | 0.518145 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2027-01-01T10:20:35.000Z | 3129 | 0.07 | 0.993217 |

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
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 14 |
| Backprop | 1 | 10 | 7 |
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

Follow: eligible: 27.69478009259259 days of ledger coverage, 29 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.92857638888889 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.976400462962964 days of ledger coverage, 29 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1728 rows, 2026-12-04T12:05:04.000Z → 2027-01-01T04:45:33.000Z, 27.7 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 134 | 0 | 0 | 84.72 | 0 | 0 | 0 | 0 | 82 | 0 | 0 | 0 | dry-run 134 | 52 | 0 |
| Forests | 345 | 11 | 0 | 308.25 | 133 | 128 | 0 | 0 | 201 | 0.00352795 | 0.0000220458 | 0.0000157537 | dry-run 345 | 0 | 5 |
| IntelligentDesign | 121 | 0 | 1 | 274.96 | 71 | 21 | 0 | 0 | 0 | 0.000327868 | 0.00000297207 | 0.00000120572 | dry-run 121 | 49 | 50 |
| Lamarck | 217 | 0 | 0 | 187.78 | 24 | 24 | 0 | 0 | 193 | 0.000245185 | 0.00000357066 | 0.00000198338 | dry-run 217 | 0 | 0 |
| Ockham | 106 | 0 | 1 | 88.05 | 30 | 29 | 0 | 0 | 75 | 0.000217018 | 0.00000939855 | 0.00000474477 | dry-run 106 | 0 | 1 |
| discovery | 117 | 1 | 0 | 102.47 | 12 | 10 | 6 | 53 | 0 | 0.000024955 | 2.13369e-7 | 3.04325e-7 | dry-run 117 | 45 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 103 | 61 | 0 | 16.26 |  |
| actualsValidation | 101 | 20 | 0 | 8.72 |  |
| fxDaily | 129 | 0 | 0 | 6.87 |  |
| quality | 101 | 31 | 0 | 115.09 | none 24 |
| snapshot | 126 | 1 | 0 | 46.39 | no-candidate 6, none 53, samples 6, skipped 60 |
| validation | 128 | 0 | 1 | 735.76 |  |

## other

Coverage: 3366 rows, 2026-12-04T12:00:08.000Z → 2027-01-01T10:15:44.000Z, 27.9 days, hosts: GRQ-11, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 53 | 1 | 0 | 83.97 | 15 | 4 | 0 | 0 | 0 | 0.0000302105 | 0.00000182789 | 7.65483e-7 | unset 53 | 37 | 11 |
| learn | 484 | 5 | 0 | 624.81 | 48 | 0 | 0 | 0 | 430 | 0 | 0 | 0 | unset 484 | 0 | 48 |
| sampler | 841 | 264 | 1 | 1316.34 | 589 | 303 | 0 | 0 | 10 | 0.0012917 | 0.0000028495 | 0.0000016796 | unset 841 | 33 | 286 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 11 | 4 | 1 | 615.77 |  |
| easy | 909 | 54 | 0 | 1266.63 |  |
| industry | 67 | 11 | 0 | 36.26 |  |
| location | 60 | 13 | 0 | 30.55 |  |
| scorer | 880 | 417 | 1 | 656.06 |  |
| worldUncertaintyIndex | 61 | 0 | 0 | 0.47 |  |

## rocket

Coverage: 5336 rows, 2026-12-04T12:03:26.000Z → 2027-01-01T10:20:35.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1381 | 40 | 3 | 1837.64 | 73 | 0 | 0 | 0 | 1256 | 0 | 0 | 0 | dry-run 1380, fallback-no-table 1 | 7 | 73 |
| sampler | 3354 | 152 | 10 | 4124.38 | 3251 | 1052 | 0 | 0 | 27 | 0.00430115 | 0.00000411375 | 0.00000203062 | dry-run 3353, fallback-no-table 1 | 4 | 2199 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 601 | 58 | 1 | 657.26 | none 4, samples 538 |

## sloth

Coverage: 9494 rows, 2026-12-04T12:06:54.000Z → 2027-01-01T11:32:55.000Z, 28.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 218 | 0 | 0 | 118.46 | 2 | 2 | 0 | 0 | 178 | 0.0000320226 | 0.00000105336 | 5.41667e-7 | fallback-ineligible 69, follow 149 | 38 | 0 |
| Forests | 2353 | 186 | 5 | 1917.76 | 982 | 934 | 0 | 0 | 1184 | 0.0334906 | 0.00002726 | 0.000021693 | fallback-ineligible 308, follow 2045 | 0 | 48 |
| IntelligentDesign | 264 | 2 | 0 | 526.76 | 103 | 48 | 0 | 0 | 0 | 0.000259672 | 0.00000196513 | 9.26439e-7 | fallback-ineligible 73, fallback-no-table 1, follow 190 | 159 | 55 |
| Lamarck | 412 | 0 | 0 | 345.94 | 60 | 60 | 0 | 0 | 352 | 0.00058897 | 0.00000566721 | 0.00000306785 | fallback-ineligible 122, follow 290 | 0 | 0 |
| Ockham | 445 | 0 | 1 | 373.35 | 153 | 142 | 0 | 0 | 291 | 0.000949729 | 0.0000088925 | 0.00000436834 | fallback-ineligible 74, follow 371 | 0 | 11 |
| discovery | 229 | 2 | 0 | 196.39 | 27 | 25 | 18 | 91 | 0 | 0.0000895608 | 0.00000118042 | 8.44841e-7 | fallback-ineligible 65, follow 164 | 91 | 2 |
| discoveryReplay | 416 | 11 | 0 | 53.49 | 69 | 59 | 307 | 15 | 1 | 0.000585939 | 0.0000062943 | 0.00000930058 | fallback-ineligible 13, follow 403 | 13 | 10 |
| sampler | 523 | 21 | 1 | 704.59 | 506 | 75 | 0 | 0 | 10 | 0.000320589 | 0.00000368257 | 0.00000145521 | fallback-ineligible 373, follow 150 | 2 | 431 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 351 | 0 | 2 | 72.35 |  |
| exchange | 291 | 0 | 0 | 110.82 |  |
| fx | 297 | 2 | 0 | 92.77 |  |
| industry | 333 | 2 | 0 | 212.64 |  |
| location | 340 | 8 | 1 | 217.85 |  |
| team | 897 | 57 | 2 | 991.58 | none 16, samples 801 |
| team-ID | 293 | 4 | 0 | 211.31 |  |
| team-backprop | 328 | 0 | 0 | 62.80 |  |
| team-discovery | 284 | 2 | 1 | 117.54 | island 2, no-candidate 7, none 237 |
| team-forests | 308 | 0 | 0 | 1.38 |  |
| team-lamarck | 284 | 8 | 1 | 227.20 |  |
| team-ockham | 316 | 0 | 0 | 1.41 |  |
| team-terminal | 312 | 1 | 0 | 21.04 | samples 261 |
