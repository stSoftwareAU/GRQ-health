# Producer return (producer-return-v1)

Generated: 2026-12-13T06:32:43.000Z | GRQ version: 1.2.157 | Window: 28 days | Half-life: 7 days

Coverage: 10062 rows, 2026-11-27T16:56:36.000Z → 2026-12-13T05:44:00.000Z, 15.5 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T05:44:00.000Z | 5786 | 0.03 | 0.996656 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 15 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 51 |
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
| Lamarck | 2 | 20 | 15 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 92 |
| Ockham | 1 | 10 | 21 |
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

Follow: eligible: 15.4928125 days of ledger coverage, 10 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 15.489074074074074 days of ledger coverage, 10 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 15.527800925925925 days of ledger coverage, 10 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 2 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 3 | 0 | 984.226 | 0 |

Follow share in the after-window: 205 of 343 producer runs (59.8%)

## elephant

Coverage: 1036 rows, 2026-11-27T17:45:00.000Z → 2026-12-13T05:34:39.000Z, 15.5 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 84 | 0 | 0 | 48.89 | 0 | 0 | 0 | 59 | 0 | 0 | 0 | dry-run 81, unset 3 | 25 | 0 |
| Forests | 200 | 1 | 1 | 170.90 | 56 | 0 | 0 | 140 | 0.00111366 | 0.00000651629 | 0.00000653206 | dry-run 188, unset 12 | 2 | 2 |
| IntelligentDesign | 64 | 0 | 0 | 147.68 | 31 | 0 | 0 | 0 | 0.00020838 | 0.00000141104 | 0.00000141104 | dry-run 59, unset 5 | 33 | 22 |
| Lamarck | 128 | 0 | 0 | 108.27 | 15 | 0 | 0 | 111 | 0.0000601852 | 5.55867e-7 | 5.55867e-7 | dry-run 117, unset 11 | 2 | 1 |
| Ockham | 62 | 0 | 0 | 48.76 | 5 | 0 | 0 | 56 | 0.0000179871 | 3.68883e-7 | 3.68883e-7 | dry-run 57, unset 5 | 1 | 1 |
| discovery | 70 | 0 | 0 | 76.74 | 0 | 0 | 3 | 0 | 0 | 0 | 0 | dry-run 60, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 70 | 70 | 0 | 8.09 |  |
| actualsValidation | 71 | 49 | 0 | 3.58 |  |
| fxDaily | 67 | 0 | 0 | 3.44 |  |
| quality | 76 | 9 | 1 | 58.51 | none 14 |
| snapshot | 68 | 0 | 0 | 16.90 | none 63, skipped 5 |
| validation | 76 | 0 | 1 | 396.73 |  |

## other

Coverage: 1729 rows, 2026-11-27T16:56:36.000Z → 2026-12-13T05:00:56.000Z, 15.5 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 49 | 0 | 0 | 73.22 | 13 | 0 | 0 | 0 | 0.000013837 | 1.88985e-7 | 1.88985e-7 | unset 49 | 36 | 8 |
| learn | 279 | 0 | 1 | 347.85 | 25 | 0 | 0 | 244 | 0 | 0 | 0 | unset 279 | 9 | 25 |
| sampler | 309 | 85 | 1 | 689.06 | 270 | 0 | 0 | 6 | 0 | 0 | 0 | unset 309 | 27 | 270 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 4 | 1 | 0 | 351.71 |  |
| easy | 465 | 5 | 0 | 697.40 |  |
| industry | 55 | 0 | 0 | 34.79 |  |
| location | 35 | 0 | 0 | 22.65 |  |
| scorer | 487 | 450 | 1 | 362.12 |  |
| worldUncertaintyIndex | 46 | 0 | 0 | 0.19 |  |

## rocket

Coverage: 2749 rows, 2026-11-27T17:02:08.000Z → 2026-12-13T04:46:24.000Z, 15.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 678 | 0 | 1 | 997.86 | 19 | 0 | 0 | 634 | 0 | 0 | 0 | dry-run 623, fallback-no-table 1, unset 54 | 24 | 19 |
| sampler | 1764 | 102 | 7 | 2291.04 | 1644 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 1577, fallback-no-table 2, unset 185 | 85 | 1644 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 307 | 2 | 1 | 361.07 | none 1, samples 290 |

## sloth

Coverage: 4548 rows, 2026-11-27T17:03:58.000Z → 2026-12-13T05:44:00.000Z, 15.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 132 | 0 | 0 | 73.62 | 0 | 0 | 0 | 105 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 7, unset 10 | 27 | 0 |
| Forests | 723 | 0 | 0 | 628.19 | 248 | 0 | 0 | 469 | 0.00483098 | 0.00000769029 | 0.00000769029 | dry-run 58, fallback-ineligible 467, follow 129, unset 69 | 6 | 11 |
| IntelligentDesign | 139 | 0 | 1 | 299.43 | 30 | 0 | 0 | 0 | 0.0000464005 | 1.5496e-7 | 1.55766e-7 | dry-run 13, fallback-ineligible 112, follow 4, unset 10 | 108 | 10 |
| Lamarck | 269 | 0 | 0 | 238.59 | 22 | 0 | 0 | 240 | 0.000185669 | 7.78199e-7 | 7.78199e-7 | dry-run 34, fallback-ineligible 190, follow 16, unset 29 | 7 | 0 |
| Ockham | 170 | 0 | 1 | 140.78 | 37 | 0 | 0 | 131 | 0.000188402 | 0.00000133832 | 0.00000134124 | dry-run 14, fallback-ineligible 106, follow 35, unset 15 | 1 | 3 |
| discovery | 148 | 0 | 0 | 162.29 | 0 | 0 | 8 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 8, unset 15 | 140 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 701 | 18 | 4 | 956.56 | 638 | 0 | 0 | 24 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 6, unset 70 | 34 | 638 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 159 | 0 | 0 | 31.92 |  |
| exchange | 140 | 0 | 1 | 35.54 |  |
| fx | 144 | 0 | 0 | 53.52 |  |
| industry | 145 | 0 | 0 | 93.10 |  |
| location | 167 | 1 | 1 | 108.24 |  |
| team | 452 | 2 | 2 | 528.70 | none 7, samples 418 |
| team-ID | 137 | 0 | 0 | 93.79 |  |
| team-backprop | 138 | 0 | 0 | 22.17 |  |
| team-discovery | 138 | 0 | 0 | 53.54 | none 29 |
| team-forests | 153 | 0 | 0 | 0.62 |  |
| team-lamarck | 141 | 4 | 0 | 108.23 |  |
| team-ockham | 130 | 0 | 0 | 0.52 |  |
| team-terminal | 143 | 0 | 0 | 9.33 | samples 118 |
