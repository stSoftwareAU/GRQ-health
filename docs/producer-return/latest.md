# Producer return (producer-return-v1)

Generated: 2026-12-13T12:38:46.000Z | GRQ version: 1.2.159 | Window: 28 days | Half-life: 7 days

Coverage: 10234 rows, 2026-11-27T16:56:36.000Z → 2026-12-13T11:39:16.000Z, 15.8 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T11:38:55.000Z | 5892 | 0.04 | 0.995893 |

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

Follow: eligible: 15.711909722222222 days of ledger coverage, 10 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 15.739537037037037 days of ledger coverage, 10 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 15.774270833333333 days of ledger coverage, 10 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 2 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 3 | 0 | 1112.52 | 0 |

Follow share in the after-window: 238 of 376 producer runs (63.3%)

## elephant

Coverage: 1066 rows, 2026-11-27T17:45:00.000Z → 2026-12-13T10:50:09.000Z, 15.7 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 87 | 0 | 0 | 50.49 | 0 | 0 | 0 | 61 | 0 | 0 | 0 | dry-run 84, unset 3 | 26 | 0 |
| Forests | 206 | 1 | 1 | 176.75 | 58 | 0 | 0 | 144 | 0.00114319 | 0.00000646794 | 0.00000648317 | dry-run 194, unset 12 | 2 | 2 |
| IntelligentDesign | 66 | 0 | 0 | 151.92 | 32 | 0 | 0 | 0 | 0.000212875 | 0.00000140126 | 0.00000140126 | dry-run 61, unset 5 | 34 | 22 |
| Lamarck | 133 | 0 | 0 | 112.66 | 15 | 0 | 0 | 116 | 0.0000601852 | 5.34203e-7 | 5.34203e-7 | dry-run 122, unset 11 | 2 | 1 |
| Ockham | 62 | 0 | 0 | 48.76 | 5 | 0 | 0 | 56 | 0.0000179871 | 3.68883e-7 | 3.68883e-7 | dry-run 57, unset 5 | 1 | 1 |
| discovery | 73 | 0 | 0 | 77.41 | 0 | 0 | 6 | 0 | 0 | 0 | 0 | dry-run 63, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 72 | 72 | 0 | 8.12 |  |
| actualsValidation | 73 | 49 | 0 | 3.83 |  |
| fxDaily | 71 | 0 | 0 | 3.48 |  |
| quality | 76 | 9 | 1 | 58.51 | none 14 |
| snapshot | 71 | 0 | 0 | 17.33 | none 63, skipped 8 |
| validation | 76 | 0 | 1 | 396.73 |  |

## other

Coverage: 1761 rows, 2026-11-27T16:56:36.000Z → 2026-12-13T11:39:16.000Z, 15.8 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 50 | 0 | 0 | 75.77 | 13 | 0 | 0 | 0 | 0.000013837 | 1.82626e-7 | 1.82626e-7 | unset 50 | 37 | 8 |
| learn | 279 | 0 | 1 | 347.85 | 25 | 0 | 0 | 244 | 0 | 0 | 0 | unset 279 | 9 | 25 |
| sampler | 315 | 85 | 1 | 705.82 | 274 | 0 | 0 | 6 | 0 | 0 | 0 | unset 315 | 29 | 274 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 4 | 1 | 0 | 351.71 |  |
| easy | 477 | 5 | 0 | 715.41 |  |
| industry | 56 | 0 | 0 | 35.51 |  |
| location | 36 | 0 | 0 | 23.29 |  |
| scorer | 497 | 460 | 1 | 370.57 |  |
| worldUncertaintyIndex | 47 | 0 | 0 | 0.20 |  |

## rocket

Coverage: 2803 rows, 2026-11-27T17:02:08.000Z → 2026-12-13T10:47:04.000Z, 15.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 695 | 0 | 1 | 1022.22 | 20 | 0 | 0 | 650 | 0 | 0 | 0 | dry-run 640, fallback-no-table 1, unset 54 | 24 | 20 |
| sampler | 1794 | 102 | 7 | 2327.94 | 1674 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 1607, fallback-no-table 2, unset 185 | 85 | 1674 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 314 | 2 | 1 | 369.23 | none 2, samples 296 |

## sloth

Coverage: 4604 rows, 2026-11-27T17:03:58.000Z → 2026-12-13T11:38:55.000Z, 15.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 133 | 0 | 0 | 73.89 | 0 | 0 | 0 | 106 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 8, unset 10 | 27 | 0 |
| Forests | 742 | 0 | 0 | 645.06 | 251 | 0 | 0 | 485 | 0.00487529 | 0.00000755789 | 0.00000755789 | dry-run 58, fallback-ineligible 467, follow 148, unset 69 | 6 | 11 |
| IntelligentDesign | 142 | 0 | 1 | 307.38 | 30 | 0 | 0 | 0 | 0.0000464005 | 1.50957e-7 | 1.51728e-7 | dry-run 13, fallback-ineligible 112, follow 7, unset 10 | 111 | 10 |
| Lamarck | 271 | 0 | 0 | 240.37 | 22 | 0 | 0 | 242 | 0.000185669 | 7.72439e-7 | 7.72439e-7 | dry-run 34, fallback-ineligible 190, follow 18, unset 29 | 7 | 0 |
| Ockham | 174 | 0 | 1 | 144.12 | 37 | 0 | 0 | 135 | 0.000188402 | 0.00000130727 | 0.0000013101 | dry-run 14, fallback-ineligible 106, follow 39, unset 15 | 1 | 3 |
| discovery | 152 | 0 | 0 | 163.07 | 0 | 0 | 12 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 12, unset 15 | 140 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 701 | 18 | 4 | 956.56 | 638 | 0 | 0 | 24 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 6, unset 70 | 34 | 638 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 161 | 0 | 0 | 32.32 |  |
| exchange | 143 | 0 | 1 | 36.48 |  |
| fx | 147 | 0 | 0 | 54.60 |  |
| industry | 149 | 0 | 0 | 95.81 |  |
| location | 168 | 1 | 1 | 108.88 |  |
| team | 454 | 2 | 2 | 531.04 | none 7, samples 420 |
| team-ID | 138 | 0 | 0 | 94.53 |  |
| team-backprop | 139 | 0 | 0 | 22.42 |  |
| team-discovery | 140 | 0 | 0 | 54.28 | none 31 |
| team-forests | 155 | 0 | 0 | 0.63 |  |
| team-lamarck | 141 | 4 | 0 | 108.23 |  |
| team-ockham | 130 | 0 | 0 | 0.52 |  |
| team-terminal | 145 | 0 | 0 | 9.39 | samples 119 |
