# Producer return (producer-return-v1)

Generated: 2026-12-15T06:09:33.000Z | GRQ version: 1.2.163 | Window: 28 days | Half-life: 7 days

Coverage: 11380 rows, 2026-11-27T16:56:36.000Z → 2026-12-15T05:39:00.000Z, 17.5 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 1.66 | 0.848329 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-15T04:13:43.000Z | 591 | 0.08 | 0.992066 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 12 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 55 |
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
| Lamarck | 2 | 20 | 14 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 97 |
| Ockham | 1 | 10 | 17 |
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

Follow: eligible: 17.340416666666666 days of ledger coverage, 12 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 17.451030092592593 days of ledger coverage, 12 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 17.524328703703702 days of ledger coverage, 12 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 4 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 5 | 0 | 1928.04 | 0 |

Follow share in the after-window: 531 of 669 producer runs (79.4%)

## elephant

Coverage: 1171 rows, 2026-11-27T17:45:00.000Z → 2026-12-15T01:55:12.000Z, 17.3 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 94 | 0 | 0 | 54.91 | 0 | 0 | 0 | 66 | 0 | 0 | 0 | dry-run 91, unset 3 | 28 | 0 |
| Forests | 226 | 1 | 1 | 195.36 | 62 | 0 | 0 | 160 | 0.0014785 | 0.0000236764 | 0.00000777997 | dry-run 214, unset 12 | 2 | 2 |
| IntelligentDesign | 76 | 0 | 0 | 178.55 | 41 | 0 | 0 | 0 | 0.000212875 | 0 | 0.00000116574 | dry-run 71, unset 5 | 35 | 31 |
| Lamarck | 147 | 0 | 0 | 124.58 | 15 | 0 | 0 | 130 | 0.0000601852 | 0 | 4.75906e-7 | dry-run 136, unset 11 | 2 | 1 |
| Ockham | 67 | 0 | 0 | 52.92 | 5 | 0 | 0 | 61 | 0.0000179871 | 0 | 3.3639e-7 | dry-run 62, unset 5 | 1 | 1 |
| discovery | 79 | 0 | 0 | 78.47 | 0 | 0 | 12 | 0 | 0 | 0 | 0 | dry-run 69, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 78 | 78 | 0 | 8.84 |  |
| actualsValidation | 79 | 49 | 0 | 4.54 |  |
| fxDaily | 81 | 0 | 0 | 3.88 |  |
| quality | 82 | 10 | 1 | 62.88 | none 15 |
| snapshot | 77 | 0 | 0 | 18.86 | none 63, skipped 14 |
| validation | 85 | 0 | 1 | 439.77 |  |

## other

Coverage: 1930 rows, 2026-11-27T16:56:36.000Z → 2026-12-14T23:33:57.000Z, 17.3 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 51 | 0 | 0 | 78.45 | 13 | 0 | 0 | 0 | 0.000013837 | n/a | 1.76373e-7 | unset 51 | 38 | 8 |
| learn | 312 | 0 | 1 | 386.88 | 28 | 0 | 0 | 274 | 0 | 0 | 0 | unset 312 | 9 | 28 |
| sampler | 343 | 86 | 1 | 771.55 | 300 | 0 | 0 | 7 | 0 | 0 | 0 | unset 343 | 29 | 300 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 4 | 1 | 0 | 351.71 |  |
| easy | 525 | 6 | 0 | 787.41 |  |
| industry | 62 | 0 | 0 | 39.19 |  |
| location | 40 | 0 | 0 | 25.88 |  |
| scorer | 543 | 506 | 1 | 403.57 |  |
| worldUncertaintyIndex | 50 | 0 | 0 | 0.22 |  |

## rocket

Coverage: 3127 rows, 2026-11-27T17:02:08.000Z → 2026-12-15T03:51:37.000Z, 17.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 767 | 0 | 1 | 1124.11 | 25 | 0 | 0 | 716 | 0 | 0 | 0 | dry-run 712, fallback-no-table 1, unset 54 | 24 | 25 |
| sampler | 2010 | 102 | 7 | 2591.23 | 1889 | 0 | 0 | 26 | 0 | 0 | 0 | dry-run 1823, fallback-no-table 2, unset 185 | 85 | 1889 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 350 | 3 | 1 | 410.24 | none 2, samples 331 |

## sloth

Coverage: 5152 rows, 2026-11-27T17:03:58.000Z → 2026-12-15T05:39:00.000Z, 17.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 144 | 0 | 0 | 78.37 | 0 | 0 | 0 | 117 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 19, unset 10 | 27 | 0 |
| Forests | 925 | 0 | 0 | 812.28 | 279 | 0 | 0 | 640 | 0.00715912 | 0.000015872 | 0.00000901436 | dry-run 58, fallback-ineligible 467, follow 331, unset 69 | 6 | 15 |
| IntelligentDesign | 161 | 0 | 1 | 349.24 | 44 | 0 | 0 | 0 | 0.0000560415 | 2.96362e-7 | 1.63298e-7 | dry-run 13, fallback-ineligible 112, follow 26, unset 10 | 116 | 22 |
| Lamarck | 294 | 0 | 0 | 259.46 | 24 | 0 | 0 | 263 | 0.000218991 | 0.00000223805 | 8.57447e-7 | dry-run 34, fallback-ineligible 190, follow 41, unset 29 | 7 | 0 |
| Ockham | 205 | 0 | 1 | 169.51 | 45 | 0 | 0 | 158 | 0.000190096 | 8.58706e-8 | 0.00000110345 | dry-run 14, fallback-ineligible 106, follow 70, unset 15 | 1 | 4 |
| discovery | 166 | 0 | 0 | 165.96 | 0 | 0 | 26 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 26, unset 15 | 140 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | n/a | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 713 | 18 | 4 | 971.69 | 650 | 0 | 0 | 24 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 18, unset 70 | 34 | 650 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 183 | 0 | 0 | 36.50 |  |
| exchange | 158 | 0 | 1 | 40.94 |  |
| fx | 165 | 0 | 0 | 60.60 |  |
| industry | 165 | 0 | 0 | 105.36 |  |
| location | 184 | 1 | 1 | 119.30 |  |
| team | 506 | 2 | 2 | 592.10 | none 7, samples 471 |
| team-ID | 154 | 0 | 0 | 106.44 |  |
| team-backprop | 151 | 0 | 0 | 24.32 |  |
| team-discovery | 154 | 0 | 0 | 60.27 | none 45 |
| team-forests | 171 | 0 | 0 | 0.69 |  |
| team-lamarck | 162 | 4 | 0 | 125.01 |  |
| team-ockham | 144 | 0 | 0 | 0.58 |  |
| team-terminal | 168 | 0 | 0 | 10.36 | samples 136 |
