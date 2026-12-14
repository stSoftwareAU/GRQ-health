# Producer return (producer-return-v1)

Generated: 2026-12-14T11:08:42.000Z | GRQ version: 1.2.159 | Window: 28 days | Half-life: 7 days

Coverage: 10886 rows, 2026-11-27T16:56:36.000Z → 2026-12-14T09:54:58.000Z, 16.7 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 0.87 | 0.91756 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-14T09:54:58.000Z | 278 | 0.05 | 0.994943 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 13 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 53 |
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
| Forests | 4 | 40 | 96 |
| Ockham | 1 | 10 | 18 |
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

Follow: eligible: 16.66982638888889 days of ledger coverage, 11 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 16.70335648148148 days of ledger coverage, 11 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 16.634189814814814 days of ledger coverage, 11 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 3 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 4 | 0 | 1574.77 | 0 |

Follow share in the after-window: 402 of 540 producer runs (74.4%)

## elephant

Coverage: 1122 rows, 2026-11-27T17:45:00.000Z → 2026-12-14T09:49:33.000Z, 16.7 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 90 | 0 | 0 | 52.63 | 0 | 0 | 0 | 63 | 0 | 0 | 0 | dry-run 87, unset 3 | 27 | 0 |
| Forests | 219 | 1 | 1 | 188.99 | 60 | 0 | 0 | 155 | 0.00129883 | 0.0000199813 | 0.00000693327 | dry-run 207, unset 12 | 2 | 2 |
| IntelligentDesign | 73 | 0 | 0 | 171.45 | 38 | 0 | 0 | 0 | 0.000212875 | 0 | 0.00000123142 | dry-run 68, unset 5 | 35 | 28 |
| Lamarck | 138 | 0 | 0 | 117.08 | 15 | 0 | 0 | 121 | 0.0000601852 | 0 | 5.12736e-7 | dry-run 127, unset 11 | 2 | 1 |
| Ockham | 65 | 0 | 0 | 51.30 | 5 | 0 | 0 | 59 | 0.0000179871 | 0 | 3.49678e-7 | dry-run 60, unset 5 | 1 | 1 |
| discovery | 75 | 0 | 0 | 77.88 | 0 | 0 | 8 | 0 | 0 | 0 | 0 | dry-run 65, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 77 | 77 | 0 | 8.51 |  |
| actualsValidation | 76 | 49 | 0 | 4.19 |  |
| fxDaily | 79 | 0 | 0 | 3.86 |  |
| quality | 77 | 10 | 1 | 61.89 | none 14 |
| snapshot | 72 | 0 | 0 | 17.75 | none 63, skipped 9 |
| validation | 81 | 0 | 1 | 419.66 |  |

## other

Coverage: 1854 rows, 2026-11-27T16:56:36.000Z → 2026-12-14T07:01:31.000Z, 16.6 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 51 | 0 | 0 | 78.45 | 13 | 0 | 0 | 0 | 0.000013837 | n/a | 1.76373e-7 | unset 51 | 38 | 8 |
| learn | 299 | 0 | 1 | 371.72 | 27 | 0 | 0 | 262 | 0 | 0 | 0 | unset 299 | 9 | 27 |
| sampler | 330 | 85 | 1 | 741.52 | 289 | 0 | 0 | 6 | 0 | 0 | 0 | unset 330 | 29 | 289 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 4 | 1 | 0 | 351.71 |  |
| easy | 501 | 5 | 0 | 751.40 |  |
| industry | 61 | 0 | 0 | 38.54 |  |
| location | 39 | 0 | 0 | 25.24 |  |
| scorer | 519 | 482 | 1 | 386.92 |  |
| worldUncertaintyIndex | 50 | 0 | 0 | 0.22 |  |

## rocket

Coverage: 2984 rows, 2026-11-27T17:02:08.000Z → 2026-12-14T09:54:58.000Z, 16.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 732 | 0 | 1 | 1075.11 | 21 | 0 | 0 | 685 | 0 | 0 | 0 | dry-run 677, fallback-no-table 1, unset 54 | 24 | 21 |
| sampler | 1916 | 102 | 7 | 2477.22 | 1796 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 1729, fallback-no-table 2, unset 185 | 85 | 1796 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 336 | 3 | 1 | 393.92 | none 2, samples 317 |

## sloth

Coverage: 4926 rows, 2026-11-27T17:03:58.000Z → 2026-12-14T08:17:12.000Z, 16.6 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 136 | 0 | 0 | 75.19 | 0 | 0 | 0 | 109 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 11, unset 10 | 27 | 0 |
| Forests | 841 | 0 | 0 | 734.19 | 264 | 0 | 0 | 571 | 0.00626975 | 0.000021494 | 0.00000863169 | dry-run 58, fallback-ineligible 467, follow 247, unset 69 | 6 | 15 |
| IntelligentDesign | 154 | 0 | 1 | 333.58 | 38 | 0 | 0 | 0 | 0.0000560415 | 5.71732e-7 | 1.70514e-7 | dry-run 13, fallback-ineligible 112, follow 19, unset 10 | 115 | 16 |
| Lamarck | 285 | 0 | 0 | 251.89 | 22 | 0 | 0 | 256 | 0.000185669 | 0 | 7.35288e-7 | dry-run 34, fallback-ineligible 190, follow 32, unset 29 | 7 | 0 |
| Ockham | 195 | 0 | 1 | 161.34 | 40 | 0 | 0 | 153 | 0.000188668 | 2.29362e-8 | 0.00000116472 | dry-run 14, fallback-ineligible 106, follow 60, unset 15 | 1 | 4 |
| discovery | 159 | 0 | 0 | 164.37 | 0 | 0 | 19 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 19, unset 15 | 140 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | n/a | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 709 | 18 | 4 | 966.37 | 646 | 0 | 0 | 24 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 14, unset 70 | 34 | 646 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 173 | 0 | 0 | 34.61 |  |
| exchange | 151 | 0 | 1 | 38.65 |  |
| fx | 160 | 0 | 0 | 59.13 |  |
| industry | 160 | 0 | 0 | 102.52 |  |
| location | 175 | 1 | 1 | 113.42 |  |
| team | 485 | 2 | 2 | 567.62 | none 7, samples 450 |
| team-ID | 148 | 0 | 0 | 102.11 |  |
| team-backprop | 147 | 0 | 0 | 23.51 |  |
| team-discovery | 150 | 0 | 0 | 58.30 | none 41 |
| team-forests | 163 | 0 | 0 | 0.66 |  |
| team-lamarck | 152 | 4 | 0 | 116.96 |  |
| team-ockham | 141 | 0 | 0 | 0.57 |  |
| team-terminal | 163 | 0 | 0 | 10.10 | samples 131 |
