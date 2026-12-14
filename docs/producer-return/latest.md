# Producer return (producer-return-v1)

Generated: 2026-12-14T04:59:55.000Z | GRQ version: 1.2.159 | Window: 28 days | Half-life: 7 days

Coverage: 10657 rows, 2026-11-27T16:56:36.000Z → 2026-12-14T04:15:07.000Z, 16.5 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 0.61 | 0.941126 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-14T01:06:19.000Z | 139 | 0.16 | 0.984065 |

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
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 14 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 96 |
| Ockham | 1 | 10 | 19 |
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

Follow: eligible: 16.229004629629628 days of ledger coverage, 11 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 16.336238425925927 days of ledger coverage, 11 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 16.32465277777778 days of ledger coverage, 11 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 3 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 4 | 0 | 1407.12 | 0 |

Follow share in the after-window: 345 of 483 producer runs (71.4%)

## elephant

Coverage: 1104 rows, 2026-11-27T17:45:00.000Z → 2026-12-13T23:14:46.000Z, 16.2 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 88 | 0 | 0 | 50.89 | 0 | 0 | 0 | 62 | 0 | n/a | 0 | dry-run 85, unset 3 | 26 | 0 |
| Forests | 216 | 1 | 1 | 186.05 | 59 | 0 | 0 | 153 | 0.00116405 | 0.00000429444 | 0.00000626824 | dry-run 204, unset 12 | 2 | 2 |
| IntelligentDesign | 69 | 0 | 0 | 160.61 | 34 | 0 | 0 | 0 | 0.000212875 | 0 | 0.00000132316 | dry-run 64, unset 5 | 35 | 24 |
| Lamarck | 137 | 0 | 0 | 116.06 | 15 | 0 | 0 | 120 | 0.0000601852 | 0 | 5.1803e-7 | dry-run 126, unset 11 | 2 | 1 |
| Ockham | 64 | 0 | 0 | 50.49 | 5 | 0 | 0 | 58 | 0.0000179871 | 0 | 3.5596e-7 | dry-run 59, unset 5 | 1 | 1 |
| discovery | 73 | 0 | 0 | 77.41 | 0 | 0 | 6 | 0 | 0 | n/a | 0 | dry-run 63, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 77 | 77 | 0 | 8.51 |  |
| actualsValidation | 73 | 49 | 0 | 3.83 |  |
| fxDaily | 79 | 0 | 0 | 3.86 |  |
| quality | 76 | 9 | 1 | 58.51 | none 14 |
| snapshot | 72 | 0 | 0 | 17.75 | none 63, skipped 9 |
| validation | 80 | 0 | 1 | 414.79 |  |

## other

Coverage: 1825 rows, 2026-11-27T16:56:36.000Z → 2026-12-14T04:15:07.000Z, 16.5 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 51 | 0 | 0 | 78.45 | 13 | 0 | 0 | 0 | 0.000013837 | n/a | 1.76373e-7 | unset 51 | 38 | 8 |
| learn | 292 | 0 | 1 | 363.34 | 26 | 0 | 0 | 256 | 0 | 0 | 0 | unset 292 | 9 | 26 |
| sampler | 324 | 85 | 1 | 724.77 | 283 | 0 | 0 | 6 | 0 | 0 | 0 | unset 324 | 29 | 283 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 4 | 1 | 0 | 351.71 |  |
| easy | 489 | 5 | 0 | 733.41 |  |
| industry | 60 | 0 | 0 | 37.98 |  |
| location | 38 | 0 | 0 | 24.58 |  |
| scorer | 519 | 482 | 1 | 386.92 |  |
| worldUncertaintyIndex | 48 | 0 | 0 | 0.21 |  |

## rocket

Coverage: 2920 rows, 2026-11-27T17:02:08.000Z → 2026-12-14T01:06:19.000Z, 16.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 718 | 0 | 1 | 1055.20 | 20 | 0 | 0 | 672 | 0 | 0 | 0 | dry-run 663, fallback-no-table 1, unset 54 | 24 | 20 |
| sampler | 1874 | 102 | 7 | 2425.90 | 1754 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 1687, fallback-no-table 2, unset 185 | 85 | 1754 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 328 | 2 | 1 | 385.75 | none 2, samples 310 |

## sloth

Coverage: 4808 rows, 2026-11-27T17:03:58.000Z → 2026-12-14T00:51:28.000Z, 16.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 135 | 0 | 0 | 74.62 | 0 | 0 | 0 | 108 | 0 | n/a | 0 | dry-run 15, fallback-ineligible 100, follow 10, unset 10 | 27 | 0 |
| Forests | 807 | 0 | 0 | 704.71 | 260 | 0 | 0 | 541 | 0.00591191 | 0.0000298992 | 0.00000843467 | dry-run 58, fallback-ineligible 467, follow 213, unset 69 | 6 | 13 |
| IntelligentDesign | 150 | 0 | 1 | 324.63 | 34 | 0 | 0 | 0 | 0.0000464005 | 0 | 1.43468e-7 | dry-run 13, fallback-ineligible 112, follow 15, unset 10 | 115 | 14 |
| Lamarck | 281 | 0 | 0 | 248.68 | 22 | 0 | 0 | 252 | 0.000185669 | 0 | 7.4605e-7 | dry-run 34, fallback-ineligible 190, follow 28, unset 29 | 7 | 0 |
| Ockham | 188 | 0 | 1 | 155.58 | 37 | 0 | 0 | 149 | 0.000188402 | 0 | 0.00000121139 | dry-run 14, fallback-ineligible 106, follow 53, unset 15 | 1 | 3 |
| discovery | 156 | 0 | 0 | 163.86 | 0 | 0 | 16 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 16, unset 15 | 140 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | n/a | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 705 | 18 | 4 | 961.37 | 642 | 0 | 0 | 24 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 10, unset 70 | 34 | 642 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 168 | 0 | 0 | 33.63 |  |
| exchange | 147 | 0 | 1 | 37.61 |  |
| fx | 154 | 0 | 0 | 57.22 |  |
| industry | 155 | 0 | 0 | 99.53 |  |
| location | 174 | 1 | 1 | 112.77 |  |
| team | 475 | 2 | 2 | 556.03 | none 7, samples 440 |
| team-ID | 145 | 0 | 0 | 99.82 |  |
| team-backprop | 144 | 0 | 0 | 22.97 |  |
| team-discovery | 147 | 0 | 0 | 56.98 | none 38 |
| team-forests | 160 | 0 | 0 | 0.65 |  |
| team-lamarck | 145 | 4 | 0 | 111.41 |  |
| team-ockham | 137 | 0 | 0 | 0.55 |  |
| team-terminal | 156 | 0 | 0 | 9.86 | samples 126 |
