# Producer return (producer-return-v1)

Generated: 2026-12-16T21:08:36.000Z | GRQ version: 1.2.184 | Window: 28 days | Half-life: 7 days

Coverage: 12547 rows, 2026-11-27T16:56:36.000Z → 2026-12-16T19:34:23.000Z, 19.1 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 3.29 | 0.722288 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-16T19:34:23.000Z | 1268 | 0.07 | 0.993542 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 10 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 58 |
| Ockham | 1 | 10 | 6 |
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
| Lamarck | 2 | 20 | 13 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 101 |
| Ockham | 1 | 10 | 15 |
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

Follow: eligible: 18.950324074074075 days of ledger coverage, 13 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 19.04314814814815 days of ledger coverage, 13 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 19.10445601851852 days of ledger coverage, 13 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 5 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 6 | 0 | 2706.08 | 0 |

Follow share in the after-window: 808 of 946 producer runs (85.4%)

## elephant

Coverage: 1282 rows, 2026-11-27T17:45:00.000Z → 2026-12-16T16:33:28.000Z, 19.0 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 105 | 0 | 0 | 62.63 | 0 | 0 | 0 | 72 | 0 | 0 | 0 | dry-run 102, unset 3 | 33 | 0 |
| Forests | 252 | 1 | 1 | 220.74 | 71 | 0 | 0 | 177 | 0.00200349 | 0.000021755 | 0.00000989291 | dry-run 240, unset 12 | 2 | 2 |
| IntelligentDesign | 82 | 0 | 0 | 189.95 | 45 | 0 | 0 | 0 | 0.000212875 | 0 | 0.00000104749 | dry-run 77, unset 5 | 37 | 35 |
| Lamarck | 164 | 0 | 0 | 139.73 | 15 | 0 | 0 | 147 | 0.0000601852 | 0 | 4.02341e-7 | dry-run 153, unset 11 | 2 | 1 |
| Ockham | 70 | 0 | 0 | 55.76 | 6 | 0 | 0 | 63 | 0.0000181708 | 3.02215e-8 | 3.14265e-7 | dry-run 65, unset 5 | 1 | 1 |
| discovery | 83 | 0 | 0 | 79.43 | 0 | 0 | 16 | 0 | 0 | 0 | 0 | dry-run 73, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 83 | 83 | 0 | 9.94 |  |
| actualsValidation | 87 | 49 | 0 | 5.58 |  |
| fxDaily | 89 | 0 | 0 | 4.48 |  |
| quality | 89 | 13 | 1 | 77.15 | none 19 |
| snapshot | 86 | 0 | 0 | 20.73 | none 63, skipped 23 |
| validation | 92 | 0 | 1 | 475.44 |  |

## other

Coverage: 2115 rows, 2026-11-27T16:56:36.000Z → 2026-12-16T17:23:25.000Z, 19.0 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 53 | 0 | 0 | 82.30 | 14 | 0 | 0 | 0 | 0.000013837 | 0 | 1.65224e-7 | unset 53 | 39 | 9 |
| learn | 346 | 0 | 1 | 425.77 | 33 | 0 | 0 | 303 | 0 | 0 | 0 | unset 346 | 9 | 33 |
| sampler | 370 | 87 | 1 | 837.24 | 322 | 0 | 0 | 8 | 0 | 0 | 0 | unset 370 | 32 | 322 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 5 | 1 | 0 | 437.31 |  |
| easy | 573 | 8 | 0 | 859.44 |  |
| industry | 64 | 0 | 0 | 40.49 |  |
| location | 45 | 0 | 0 | 29.09 |  |
| scorer | 604 | 558 | 1 | 444.93 |  |
| worldUncertaintyIndex | 55 | 0 | 0 | 0.24 |  |

## rocket

Coverage: 3432 rows, 2026-11-27T17:02:08.000Z → 2026-12-16T18:04:16.000Z, 19.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 842 | 0 | 1 | 1232.44 | 26 | 0 | 0 | 790 | 0 | 0 | 0 | dry-run 787, fallback-no-table 1, unset 54 | 24 | 26 |
| sampler | 2205 | 102 | 7 | 2831.07 | 2082 | 0 | 0 | 27 | 0 | 0 | 0 | dry-run 2018, fallback-no-table 2, unset 185 | 86 | 2082 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 385 | 3 | 1 | 451.10 | none 2, samples 366 |

## sloth

Coverage: 5718 rows, 2026-11-27T17:03:58.000Z → 2026-12-16T19:34:23.000Z, 19.1 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 152 | 0 | 0 | 83.44 | 0 | 0 | 0 | 122 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 27, unset 10 | 30 | 0 |
| Forests | 1103 | 0 | 0 | 970.62 | 343 | 0 | 0 | 754 | 0.00989128 | 0.0000166054 | 0.0000108553 | dry-run 58, fallback-ineligible 467, follow 509, unset 69 | 6 | 17 |
| IntelligentDesign | 180 | 0 | 1 | 386.61 | 59 | 0 | 0 | 0 | 0.000057034 | 1.52132e-7 | 1.4838e-7 | dry-run 13, fallback-ineligible 112, follow 45, unset 10 | 120 | 35 |
| Lamarck | 321 | 0 | 0 | 281.92 | 25 | 0 | 0 | 289 | 0.000225586 | 0.0000010688 | 8.12908e-7 | dry-run 34, fallback-ineligible 190, follow 68, unset 29 | 7 | 0 |
| Ockham | 230 | 0 | 1 | 190.89 | 54 | 0 | 0 | 174 | 0.000201108 | 3.09076e-7 | 9.99365e-7 | dry-run 14, fallback-ineligible 106, follow 95, unset 15 | 1 | 4 |
| discovery | 176 | 0 | 0 | 168.18 | 0 | 0 | 36 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 36, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 722 | 18 | 4 | 982.86 | 658 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 27, unset 70 | 34 | 658 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 201 | 0 | 0 | 39.98 |  |
| exchange | 178 | 0 | 1 | 49.80 |  |
| fx | 185 | 0 | 0 | 66.31 |  |
| industry | 180 | 0 | 0 | 114.66 |  |
| location | 210 | 1 | 1 | 136.11 |  |
| team | 567 | 2 | 2 | 663.02 | none 7, samples 532 |
| team-ID | 176 | 0 | 0 | 122.80 |  |
| team-backprop | 170 | 0 | 0 | 27.76 |  |
| team-discovery | 171 | 0 | 0 | 66.87 | none 62 |
| team-forests | 192 | 0 | 0 | 0.78 |  |
| team-lamarck | 176 | 4 | 0 | 136.53 |  |
| team-ockham | 162 | 0 | 0 | 0.66 |  |
| team-terminal | 186 | 0 | 0 | 11.65 | samples 152 |
