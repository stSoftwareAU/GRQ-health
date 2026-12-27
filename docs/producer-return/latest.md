# Producer return (producer-return-v1)

Generated: 2026-12-27T18:38:25.000Z | GRQ version: 1.2.289 | Window: 28 days | Half-life: 7 days

Coverage: 19333 rows, 2026-11-29T18:39:19.000Z → 2026-12-27T17:30:19.000Z, 28.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-29T18:39:19.000Z | 2026-12-13T14:17:31.000Z | 5245 | 14.18 | 0.245555 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 2.71 | 0.764638 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 1.92 | 0.827107 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2026-12-27T17:30:19.000Z | 874 | 0.05 | 0.995328 |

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
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 50 |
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
| discovery | 1 | 10 | 7 |
| team | 1 | 10 | 10 |
| team-ID | 1 | 10 | 10 |
| team-discovery | 1 | 10 | 10 |
| team-terminal | 1 | 10 | 10 |
| team-lamarck | 1 | 10 | 10 |
| team-backprop | 1 | 10 | 10 |
| team-forests | 1 | 10 | 10 |
| team-ockham | 1 | 10 | 10 |
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 9 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 62 |
| Ockham | 1 | 10 | 12 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 50 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.65134259259259 days of ledger coverage, 24 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.943622685185186 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.942777777777778 days of ledger coverage, 24 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1861 rows, 2026-11-29T18:45:56.000Z → 2026-12-27T10:23:52.000Z, 27.7 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 148 | 0 | 0 | 90.86 | 0 | 0 | 0 | 0 | 98 | 0 | 0 | 0 | dry-run 148 | 50 | 0 |
| Forests | 370 | 11 | 0 | 322.72 | 132 | 126 | 0 | 0 | 227 | 0.00364791 | 0.0000413633 | 0.0000146139 | dry-run 370 | 0 | 6 |
| IntelligentDesign | 128 | 0 | 1 | 294.27 | 73 | 17 | 0 | 0 | 0 | 0.000285141 | 0.00000529987 | 7.78069e-7 | dry-run 128 | 54 | 56 |
| Lamarck | 236 | 0 | 0 | 200.89 | 24 | 23 | 0 | 0 | 212 | 0.00018262 | 0.00000498656 | 0.00000119271 | dry-run 236 | 0 | 1 |
| Ockham | 109 | 0 | 1 | 89.29 | 25 | 24 | 0 | 0 | 83 | 0.000164082 | 0.0000176482 | 0.00000322517 | dry-run 109 | 0 | 1 |
| discovery | 126 | 0 | 0 | 108.54 | 12 | 10 | 3 | 52 | 0 | 0.000024955 | 4.48366e-7 | 4.36439e-7 | dry-run 126 | 59 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 119 | 91 | 0 | 16.72 |  |
| actualsValidation | 115 | 46 | 0 | 8.82 |  |
| fxDaily | 131 | 0 | 0 | 6.91 |  |
| quality | 116 | 19 | 0 | 101.51 | none 28 |
| snapshot | 135 | 0 | 0 | 44.02 | no-candidate 2, none 70, samples 4, skipped 59 |
| validation | 128 | 0 | 1 | 691.99 |  |

## other

Coverage: 3272 rows, 2026-11-29T18:43:14.000Z → 2026-12-27T14:19:30.000Z, 27.8 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 69 | 1 | 0 | 108.17 | 20 | 5 | 0 | 0 | 0 | 0.0000152828 | 0.0000013208 | 1.37432e-7 | unset 69 | 48 | 15 |
| learn | 489 | 0 | 0 | 623.13 | 52 | 0 | 0 | 0 | 436 | 0 | 0 | 0 | unset 489 | 0 | 52 |
| sampler | 753 | 276 | 1 | 1259.91 | 525 | 145 | 0 | 0 | 12 | 0.000410172 | 0.00000271306 | 5.7025e-7 | unset 753 | 27 | 380 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 9 | 3 | 0 | 560.23 |  |
| easy | 859 | 9 | 0 | 1263.75 |  |
| industry | 82 | 8 | 0 | 47.13 |  |
| location | 65 | 13 | 0 | 33.78 |  |
| scorer | 873 | 552 | 1 | 650.22 |  |
| worldUncertaintyIndex | 73 | 0 | 0 | 0.42 |  |

## rocket

Coverage: 5132 rows, 2026-11-29T18:51:30.000Z → 2026-12-27T17:30:19.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1312 | 0 | 4 | 1862.22 | 53 | 0 | 0 | 0 | 1245 | 0 | 0 | 0 | dry-run 1311, fallback-no-table 1 | 8 | 53 |
| sampler | 3259 | 101 | 11 | 4099.45 | 3207 | 523 | 0 | 0 | 35 | 0.00169752 | 0.00000551836 | 7.7048e-7 | dry-run 3258, fallback-no-table 1 | 4 | 2684 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 561 | 3 | 2 | 657.29 | none 3, samples 553 |

## sloth

Coverage: 9068 rows, 2026-11-29T18:39:19.000Z → 2026-12-27T17:16:55.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 223 | 0 | 0 | 120.55 | 0 | 0 | 0 | 0 | 184 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 100, follow 111 | 39 | 0 |
| Forests | 2199 | 186 | 5 | 1772.07 | 773 | 737 | 0 | 0 | 1239 | 0.0297222 | 0.0000506896 | 0.0000209021 | dry-run 33, fallback-ineligible 467, follow 1699 | 0 | 36 |
| IntelligentDesign | 263 | 0 | 1 | 562.03 | 96 | 39 | 0 | 0 | 0 | 0.000161642 | 0.00000218472 | 4.40034e-7 | dry-run 7, fallback-ineligible 112, fallback-no-table 1, follow 143 | 166 | 57 |
| Lamarck | 425 | 0 | 0 | 359.82 | 30 | 30 | 0 | 0 | 395 | 0.000265348 | 0.00000557408 | 0.00000104086 | dry-run 22, fallback-ineligible 190, follow 213 | 0 | 0 |
| Ockham | 406 | 0 | 2 | 339.04 | 126 | 113 | 0 | 0 | 278 | 0.000493386 | 0.0000175879 | 0.00000210806 | dry-run 9, fallback-ineligible 106, follow 291 | 0 | 13 |
| discovery | 242 | 0 | 0 | 201.51 | 15 | 13 | 9 | 91 | 0 | 0.0000170929 | 6.16624e-7 | 2.1586e-7 | dry-run 6, fallback-ineligible 113, follow 123 | 127 | 2 |
| discoveryReplay | 235 | 0 | 0 | 33.07 | 43 | 36 | 114 | 15 | 1 | 0.000463383 | 0.00000964322 | 0.0000164341 | dry-run 7, fallback-ineligible 55, follow 173 | 62 | 7 |
| sampler | 699 | 18 | 2 | 945.68 | 672 | 37 | 0 | 0 | 22 | 0.0000856447 | 0.00000128309 | 2.51633e-7 | dry-run 39, fallback-ineligible 558, follow 102 | 2 | 635 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 327 | 0 | 2 | 63.38 |  |
| exchange | 273 | 0 | 0 | 97.15 |  |
| fx | 279 | 0 | 0 | 91.32 |  |
| industry | 298 | 0 | 0 | 190.82 |  |
| location | 311 | 1 | 1 | 201.70 |  |
| team | 858 | 2 | 4 | 998.67 | none 16, samples 822 |
| team-ID | 279 | 0 | 0 | 199.85 |  |
| team-backprop | 299 | 0 | 0 | 54.76 |  |
| team-discovery | 277 | 0 | 0 | 113.06 | island 1, no-candidate 3, none 190 |
| team-forests | 301 | 0 | 0 | 1.32 |  |
| team-lamarck | 283 | 4 | 1 | 225.02 |  |
| team-ockham | 292 | 0 | 0 | 1.25 |  |
| team-terminal | 299 | 0 | 0 | 18.84 | samples 250 |
