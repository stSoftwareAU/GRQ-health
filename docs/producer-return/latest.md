# Producer return (producer-return-v1)

Generated: 2026-12-31T23:26:25.000Z | GRQ version: 1.2.328 | Window: 28 days | Half-life: 7 days

Coverage: 19912 rows, 2026-12-03T23:31:55.000Z → 2026-12-31T22:15:40.000Z, 27.9 days, hosts: GRQ-10, GRQ-11, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-03T23:31:55.000Z | 2026-12-13T14:17:31.000Z | 3642 | 18.38 | 0.162006 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 6.91 | 0.504473 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 6.12 | 0.545687 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-31T22:15:40.000Z | 2912 | 0.05 | 0.995147 |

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
| Forests | 3 | 30 | 48 |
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
| Forests | 4 | 40 | 63 |
| Ockham | 1 | 10 | 18 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 32 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.80994212962963 days of ledger coverage, 28 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.94636574074074 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.930162037037036 days of ledger coverage, 28 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1757 rows, 2026-12-04T00:12:32.000Z → 2026-12-31T19:38:51.000Z, 27.8 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 141 | 0 | 0 | 88.33 | 0 | 0 | 0 | 0 | 88 | 0 | 0 | 0 | dry-run 141 | 53 | 0 |
| Forests | 347 | 11 | 0 | 309.56 | 130 | 125 | 0 | 0 | 206 | 0.00367036 | 0.0000232706 | 0.0000159671 | dry-run 347 | 0 | 5 |
| IntelligentDesign | 122 | 0 | 1 | 277.28 | 70 | 21 | 0 | 0 | 0 | 0.000327868 | 0.00000321257 | 0.00000119817 | dry-run 122 | 51 | 49 |
| Lamarck | 223 | 0 | 0 | 192.75 | 24 | 24 | 0 | 0 | 199 | 0.000245185 | 0.00000363972 | 0.00000194444 | dry-run 223 | 0 | 0 |
| Ockham | 107 | 0 | 1 | 88.85 | 29 | 28 | 0 | 0 | 77 | 0.000180509 | 0.00000797559 | 0.00000386553 | dry-run 107 | 0 | 1 |
| discovery | 115 | 1 | 0 | 98.32 | 12 | 10 | 6 | 53 | 0 | 0.000024955 | 2.54626e-7 | 3.40664e-7 | dry-run 115 | 43 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 106 | 65 | 0 | 17.09 |  |
| actualsValidation | 105 | 25 | 0 | 8.74 |  |
| fxDaily | 128 | 0 | 0 | 6.86 |  |
| quality | 106 | 30 | 0 | 114.22 | none 24 |
| snapshot | 130 | 1 | 0 | 47.32 | no-candidate 6, none 57, samples 6, skipped 60 |
| validation | 127 | 0 | 1 | 729.21 |  |

## other

Coverage: 3345 rows, 2026-12-03T23:59:01.000Z → 2026-12-31T20:00:07.000Z, 27.8 days, hosts: GRQ-11, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 52 | 1 | 0 | 82.34 | 14 | 3 | 0 | 0 | 0 | 0.0000119917 | 8.05035e-7 | 3.07426e-7 | unset 52 | 37 | 11 |
| learn | 482 | 5 | 0 | 620.42 | 46 | 0 | 0 | 0 | 430 | 0 | 0 | 0 | unset 482 | 0 | 46 |
| sampler | 833 | 275 | 1 | 1312.51 | 583 | 288 | 0 | 0 | 11 | 0.0012553 | 0.00000299477 | 0.00000165905 | unset 833 | 31 | 295 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 11 | 4 | 1 | 615.77 |  |
| easy | 906 | 54 | 0 | 1263.24 |  |
| industry | 67 | 11 | 0 | 36.37 |  |
| location | 60 | 13 | 0 | 30.55 |  |
| scorer | 872 | 431 | 1 | 650.85 |  |
| worldUncertaintyIndex | 62 | 0 | 0 | 0.47 |  |

## rocket

Coverage: 5336 rows, 2026-12-03T23:32:54.000Z → 2026-12-31T22:15:40.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1392 | 40 | 3 | 1861.33 | 77 | 0 | 0 | 0 | 1263 | 0 | 0 | 0 | dry-run 1391, fallback-no-table 1 | 7 | 77 |
| sampler | 3338 | 160 | 11 | 4103.05 | 3233 | 995 | 0 | 0 | 28 | 0.00424636 | 0.0000044448 | 0.00000202724 | dry-run 3337, fallback-no-table 1 | 4 | 2238 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 606 | 58 | 1 | 660.41 | none 4, samples 543 |

## sloth

Coverage: 9474 rows, 2026-12-03T23:31:55.000Z → 2026-12-31T21:51:21.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 221 | 0 | 0 | 119.74 | 2 | 2 | 0 | 0 | 179 | 0.0000320226 | 0.00000117384 | 5.50378e-7 | fallback-ineligible 78, follow 143 | 40 | 0 |
| Forests | 2338 | 186 | 5 | 1905.84 | 963 | 921 | 0 | 0 | 1188 | 0.0337808 | 0.0000284797 | 0.0000219399 | fallback-ineligible 323, follow 2015 | 0 | 42 |
| IntelligentDesign | 266 | 2 | 0 | 533.63 | 102 | 46 | 0 | 0 | 0 | 0.000249909 | 0.00000211745 | 8.98679e-7 | fallback-ineligible 81, fallback-no-table 1, follow 184 | 162 | 56 |
| Lamarck | 414 | 0 | 0 | 347.68 | 60 | 60 | 0 | 0 | 354 | 0.00058897 | 0.00000583432 | 0.00000303312 | fallback-ineligible 127, follow 287 | 0 | 0 |
| Ockham | 442 | 0 | 2 | 370.23 | 153 | 142 | 0 | 0 | 287 | 0.000949729 | 0.00000978922 | 0.00000442759 | fallback-ineligible 80, follow 362 | 0 | 11 |
| discovery | 231 | 2 | 0 | 197.24 | 25 | 23 | 18 | 91 | 0 | 0.0000890121 | 0.00000127826 | 8.73187e-7 | fallback-ineligible 71, follow 160 | 95 | 2 |
| discoveryReplay | 402 | 11 | 0 | 51.03 | 64 | 54 | 292 | 15 | 1 | 0.000585267 | 0.00000682433 | 0.0000100577 | fallback-ineligible 19, follow 383 | 19 | 10 |
| sampler | 547 | 21 | 1 | 736.95 | 527 | 71 | 0 | 0 | 13 | 0.000277762 | 0.00000335185 | 0.00000120686 | fallback-ineligible 402, follow 145 | 2 | 456 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 347 | 0 | 2 | 71.23 |  |
| exchange | 288 | 0 | 0 | 109.07 |  |
| fx | 293 | 2 | 0 | 91.83 |  |
| industry | 330 | 2 | 0 | 210.81 |  |
| location | 338 | 8 | 1 | 216.48 |  |
| team | 896 | 57 | 2 | 984.89 | none 14, samples 803 |
| team-ID | 295 | 4 | 0 | 212.63 |  |
| team-backprop | 328 | 0 | 0 | 62.15 |  |
| team-discovery | 280 | 2 | 1 | 116.15 | island 2, no-candidate 7, none 228 |
| team-forests | 307 | 0 | 0 | 1.37 |  |
| team-lamarck | 282 | 8 | 1 | 225.60 |  |
| team-ockham | 314 | 0 | 0 | 1.40 |  |
| team-terminal | 315 | 1 | 0 | 21.28 | samples 264 |
