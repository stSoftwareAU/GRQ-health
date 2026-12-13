# Producer return (producer-return-v1)

Generated: 2026-12-13T00:32:29.000Z | GRQ version: 1.2.153 | Window: 28 days | Half-life: 7 days

Coverage: 9894 rows, 2026-11-27T16:56:36.000Z → 2026-12-12T23:20:29.000Z, 15.3 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-12T23:18:04.000Z | 5699 | 0.05 | 0.994896 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 15 |
| Lamarck | 2 | 20 | 9 |
| Backprop | 1 | 10 | 4 |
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

Follow: eligible: 15.069965277777778 days of ledger coverage, 10 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 15.261064814814814 days of ledger coverage, 10 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 15.261469907407408 days of ledger coverage, 10 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 2 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 2 | 0 | 890.886 | 0 |

Follow share in the after-window: 168 of 306 producer runs (54.9%)

## elephant

Coverage: 1016 rows, 2026-11-27T17:45:00.000Z → 2026-12-12T19:25:45.000Z, 15.1 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 81 | 0 | 0 | 47.94 | 0 | 0 | 0 | 56 | 0 | 0 | 0 | dry-run 78, unset 3 | 25 | 0 |
| Forests | 198 | 1 | 1 | 169.26 | 56 | 0 | 0 | 138 | 0.00111366 | 0.0000065795 | 0.00000659545 | dry-run 186, unset 12 | 2 | 2 |
| IntelligentDesign | 63 | 0 | 0 | 144.59 | 31 | 0 | 0 | 0 | 0.00020838 | 0.0000014412 | 0.0000014412 | dry-run 58, unset 5 | 32 | 22 |
| Lamarck | 124 | 0 | 0 | 104.69 | 15 | 0 | 0 | 107 | 0.0000601852 | 5.74879e-7 | 5.74879e-7 | dry-run 113, unset 11 | 2 | 1 |
| Ockham | 62 | 0 | 0 | 48.76 | 5 | 0 | 0 | 56 | 0.0000179871 | 3.68883e-7 | 3.68883e-7 | dry-run 57, unset 5 | 1 | 1 |
| discovery | 68 | 0 | 0 | 76.14 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 58, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 68 | 68 | 0 | 7.49 |  |
| actualsValidation | 69 | 49 | 0 | 3.32 |  |
| fxDaily | 66 | 0 | 0 | 3.42 |  |
| quality | 74 | 8 | 1 | 57.50 | none 13 |
| snapshot | 68 | 0 | 0 | 16.90 | none 63, skipped 5 |
| validation | 75 | 0 | 1 | 392.34 |  |

## other

Coverage: 1698 rows, 2026-11-27T16:56:36.000Z → 2026-12-12T20:13:43.000Z, 15.1 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 49 | 0 | 0 | 73.22 | 13 | 0 | 0 | 0 | 0.000013837 | 1.88985e-7 | 1.88985e-7 | unset 49 | 36 | 8 |
| learn | 272 | 0 | 1 | 339.50 | 24 | 0 | 0 | 238 | 0 | 0 | 0 | unset 272 | 9 | 24 |
| sampler | 309 | 85 | 1 | 689.06 | 270 | 0 | 0 | 6 | 0 | 0 | 0 | unset 309 | 27 | 270 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 4 | 1 | 0 | 351.71 |  |
| easy | 453 | 5 | 0 | 679.50 |  |
| industry | 55 | 0 | 0 | 34.79 |  |
| location | 35 | 0 | 0 | 22.65 |  |
| scorer | 475 | 441 | 1 | 353.86 |  |
| worldUncertaintyIndex | 46 | 0 | 0 | 0.19 |  |

## rocket

Coverage: 2718 rows, 2026-11-27T17:02:08.000Z → 2026-12-12T23:18:04.000Z, 15.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 669 | 0 | 1 | 984.51 | 19 | 0 | 0 | 625 | 0 | 0 | 0 | dry-run 614, fallback-no-table 1, unset 54 | 24 | 19 |
| sampler | 1742 | 102 | 7 | 2261.83 | 1623 | 0 | 0 | 24 | 0 | 0 | 0 | dry-run 1555, fallback-no-table 2, unset 185 | 85 | 1623 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 307 | 2 | 1 | 361.07 | none 1, samples 290 |

## sloth

Coverage: 4462 rows, 2026-11-27T17:03:58.000Z → 2026-12-12T23:20:29.000Z, 15.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 130 | 0 | 0 | 72.72 | 0 | 0 | 0 | 103 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 5, unset 10 | 27 | 0 |
| Forests | 697 | 0 | 0 | 605.80 | 242 | 0 | 0 | 449 | 0.00469222 | 0.00000774555 | 0.00000774555 | dry-run 58, fallback-ineligible 467, follow 103, unset 69 | 6 | 11 |
| IntelligentDesign | 138 | 0 | 1 | 297.29 | 30 | 0 | 0 | 0 | 0.0000464005 | 1.56076e-7 | 1.56885e-7 | dry-run 13, fallback-ineligible 112, follow 3, unset 10 | 107 | 10 |
| Lamarck | 265 | 0 | 0 | 235.25 | 22 | 0 | 0 | 236 | 0.000185669 | 7.8925e-7 | 7.8925e-7 | dry-run 34, fallback-ineligible 190, follow 12, unset 29 | 7 | 0 |
| Ockham | 167 | 0 | 1 | 138.38 | 37 | 0 | 0 | 128 | 0.000188402 | 0.00000136153 | 0.0000013645 | dry-run 14, fallback-ineligible 106, follow 32, unset 15 | 1 | 3 |
| discovery | 148 | 0 | 0 | 162.29 | 0 | 0 | 8 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 8, unset 15 | 140 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 700 | 18 | 4 | 955.16 | 637 | 0 | 0 | 24 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 5, unset 70 | 34 | 637 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 155 | 0 | 0 | 31.02 |  |
| exchange | 137 | 0 | 1 | 34.59 |  |
| fx | 142 | 0 | 0 | 53.04 |  |
| industry | 143 | 0 | 0 | 91.67 |  |
| location | 160 | 1 | 1 | 103.72 |  |
| team | 442 | 2 | 2 | 518.08 | none 7, samples 409 |
| team-ID | 133 | 0 | 0 | 92.35 |  |
| team-backprop | 135 | 0 | 0 | 21.72 |  |
| team-discovery | 134 | 0 | 0 | 52.12 | none 25 |
| team-forests | 149 | 0 | 0 | 0.60 |  |
| team-lamarck | 138 | 4 | 0 | 105.74 |  |
| team-ockham | 130 | 0 | 0 | 0.52 |  |
| team-terminal | 140 | 0 | 0 | 9.20 | samples 116 |
