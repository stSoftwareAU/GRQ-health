# Producer return (producer-return-v1)

Generated: 2026-12-13T20:10:16.000Z | GRQ version: 1.2.159 | Window: 28 days | Half-life: 7 days

Coverage: 10403 rows, 2026-11-27T16:56:36.000Z → 2026-12-13T18:40:06.000Z, 16.1 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 5988 | 0.24 | 0.976035 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-13T16:53:23.000Z | 9 | 0.14 | 0.986553 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 5 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 14 |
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

Follow: eligible: 15.883136574074074 days of ledger coverage, 10 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 15.99392361111111 days of ledger coverage, 10 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 15.978645833333333 days of ledger coverage, 10 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 2 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 3 | 0 | 1235.21 | 0 |

Follow share in the after-window: 283 of 421 producer runs (67.2%)

## elephant

Coverage: 1083 rows, 2026-11-27T17:45:00.000Z → 2026-12-13T14:56:43.000Z, 15.9 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 88 | 0 | 0 | 50.89 | 0 | 0 | 0 | 62 | 0 | n/a | 0 | dry-run 85, unset 3 | 26 | 0 |
| Forests | 211 | 1 | 1 | 181.20 | 58 | 0 | 0 | 149 | 0.00114319 | n/a | 0.00000632368 | dry-run 199, unset 12 | 2 | 2 |
| IntelligentDesign | 68 | 0 | 0 | 157.74 | 33 | 0 | 0 | 0 | 0.000212875 | 0 | 0.00000134929 | dry-run 63, unset 5 | 35 | 23 |
| Lamarck | 134 | 0 | 0 | 113.47 | 15 | 0 | 0 | 117 | 0.0000601852 | n/a | 5.30419e-7 | dry-run 123, unset 11 | 2 | 1 |
| Ockham | 63 | 0 | 0 | 49.68 | 5 | 0 | 0 | 57 | 0.0000179871 | n/a | 3.62068e-7 | dry-run 58, unset 5 | 1 | 1 |
| discovery | 73 | 0 | 0 | 77.41 | 0 | 0 | 6 | 0 | 0 | n/a | 0 | dry-run 63, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 75 | 75 | 0 | 8.46 |  |
| actualsValidation | 73 | 49 | 0 | 3.83 |  |
| fxDaily | 74 | 0 | 0 | 3.79 |  |
| quality | 76 | 9 | 1 | 58.51 | none 14 |
| snapshot | 71 | 0 | 0 | 17.33 | none 63, skipped 8 |
| validation | 77 | 0 | 1 | 402.11 |  |

## other

Coverage: 1780 rows, 2026-11-27T16:56:36.000Z → 2026-12-13T18:40:06.000Z, 16.1 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 51 | 0 | 0 | 78.45 | 13 | 0 | 0 | 0 | 0.000013837 | n/a | 1.76373e-7 | unset 51 | 38 | 8 |
| learn | 285 | 0 | 1 | 355.43 | 25 | 0 | 0 | 250 | 0 | n/a | 0 | unset 285 | 9 | 25 |
| sampler | 317 | 85 | 1 | 708.74 | 276 | 0 | 0 | 6 | 0 | n/a | 0 | unset 317 | 29 | 276 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 4 | 1 | 0 | 351.71 |  |
| easy | 483 | 5 | 0 | 724.41 |  |
| industry | 57 | 0 | 0 | 36.15 |  |
| location | 38 | 0 | 0 | 24.58 |  |
| scorer | 497 | 460 | 1 | 370.57 |  |
| worldUncertaintyIndex | 48 | 0 | 0 | 0.21 |  |

## rocket

Coverage: 2851 rows, 2026-11-27T17:02:08.000Z → 2026-12-13T16:53:23.000Z, 16.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 702 | 0 | 1 | 1032.42 | 20 | 0 | 0 | 656 | 0 | 0 | 0 | dry-run 647, fallback-no-table 1, unset 54 | 24 | 20 |
| sampler | 1828 | 102 | 7 | 2370.07 | 1708 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 1641, fallback-no-table 2, unset 185 | 85 | 1708 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 321 | 2 | 1 | 377.53 | none 2, samples 303 |

## sloth

Coverage: 4689 rows, 2026-11-27T17:03:58.000Z → 2026-12-13T16:33:13.000Z, 16.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 134 | 0 | 0 | 74.23 | 0 | 0 | 0 | 107 | 0 | n/a | 0 | dry-run 15, fallback-ineligible 100, follow 9, unset 10 | 27 | 0 |
| Forests | 769 | 0 | 0 | 670.11 | 257 | 0 | 0 | 506 | 0.0049311 | 0 | 0.00000735846 | dry-run 58, fallback-ineligible 467, follow 175, unset 69 | 6 | 12 |
| IntelligentDesign | 147 | 0 | 1 | 316.71 | 31 | 0 | 0 | 0 | 0.0000464005 | n/a | 1.47235e-7 | dry-run 13, fallback-ineligible 112, follow 12, unset 10 | 115 | 11 |
| Lamarck | 275 | 0 | 0 | 243.71 | 22 | 0 | 0 | 246 | 0.000185669 | n/a | 7.61828e-7 | dry-run 34, fallback-ineligible 190, follow 22, unset 29 | 7 | 0 |
| Ockham | 179 | 0 | 1 | 148.20 | 37 | 0 | 0 | 140 | 0.000188402 | 0 | 0.00000127389 | dry-run 14, fallback-ineligible 106, follow 44, unset 15 | 1 | 3 |
| discovery | 153 | 0 | 0 | 163.27 | 0 | 0 | 13 | 0 | 0 | n/a | 0 | dry-run 12, fallback-ineligible 113, follow 13, unset 15 | 140 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | n/a | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 703 | 18 | 4 | 958.97 | 640 | 0 | 0 | 24 | 0 | n/a | 0 | dry-run 67, fallback-ineligible 558, follow 8, unset 70 | 34 | 640 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 164 | 0 | 0 | 32.86 |  |
| exchange | 144 | 0 | 1 | 36.68 |  |
| fx | 150 | 0 | 0 | 55.56 |  |
| industry | 152 | 0 | 0 | 97.64 |  |
| location | 172 | 1 | 1 | 111.48 |  |
| team | 464 | 2 | 2 | 541.91 | none 7, samples 429 |
| team-ID | 141 | 0 | 0 | 96.82 |  |
| team-backprop | 140 | 0 | 0 | 22.55 |  |
| team-discovery | 142 | 0 | 0 | 55.16 | none 33 |
| team-forests | 157 | 0 | 0 | 0.64 |  |
| team-lamarck | 144 | 4 | 0 | 110.61 |  |
| team-ockham | 130 | 0 | 0 | 0.52 |  |
| team-terminal | 150 | 0 | 0 | 9.69 | samples 123 |
