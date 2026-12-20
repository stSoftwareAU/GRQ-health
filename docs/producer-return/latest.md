# Producer return (producer-return-v1)

Generated: 2026-12-20T08:01:45.000Z | GRQ version: 1.2.202 | Window: 28 days | Half-life: 7 days

Coverage: 14925 rows, 2026-11-27T16:56:36.000Z → 2026-12-20T07:12:44.000Z, 22.6 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 6.74 | 0.513088 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-20T07:12:44.000Z | 2707 | 0.03 | 0.996635 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 9 |
| Lamarck | 2 | 20 | 8 |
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
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 12 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 102 |
| Ockham | 1 | 10 | 14 |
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

Follow: eligible: 22.303113425925925 days of ledger coverage, 17 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 22.478032407407408 days of ledger coverage, 17 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 22.589421296296297 days of ledger coverage, 17 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 9 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 10 | 0 | 4334.5 | 0 |

Follow share in the after-window: 1419 of 1558 producer runs (91.1%)

## elephant

Coverage: 1523 rows, 2026-11-27T17:45:00.000Z → 2026-12-20T01:01:29.000Z, 22.3 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 121 | 0 | 0 | 72.42 | 0 | 0 | 0 | 85 | 0 | 0 | 0 | dry-run 118, unset 3 | 36 | 0 |
| Forests | 304 | 1 | 1 | 266.34 | 100 | 0 | 0 | 200 | 0.0025054 | 0.0000159987 | 0.0000109461 | dry-run 292, unset 12 | 2 | 4 |
| IntelligentDesign | 100 | 0 | 1 | 229.50 | 60 | 0 | 0 | 0 | 0.000242288 | 3.9271e-7 | 9.00122e-7 | dry-run 95, unset 5 | 39 | 46 |
| Lamarck | 196 | 0 | 0 | 166.60 | 19 | 0 | 0 | 175 | 0.000110766 | 9.52033e-7 | 7.31237e-7 | dry-run 185, unset 11 | 2 | 1 |
| Ockham | 83 | 0 | 0 | 66.69 | 9 | 0 | 0 | 73 | 0.000019021 | 6.07672e-8 | 2.41703e-7 | dry-run 78, unset 5 | 1 | 1 |
| discovery | 100 | 0 | 0 | 83.36 | 0 | 0 | 33 | 0 | 0 | 0 | 0 | dry-run 90, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 98 | 98 | 0 | 11.70 |  |
| actualsValidation | 96 | 49 | 0 | 6.63 |  |
| fxDaily | 110 | 0 | 0 | 5.44 |  |
| quality | 100 | 13 | 1 | 85.82 | none 23 |
| snapshot | 106 | 0 | 0 | 25.05 | none 63, skipped 43 |
| validation | 109 | 0 | 1 | 563.95 |  |

## other

Coverage: 2469 rows, 2026-11-27T16:56:36.000Z → 2026-12-20T03:23:05.000Z, 22.4 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 61 | 0 | 0 | 92.97 | 17 | 0 | 0 | 0 | 0.000013837 | 0 | 1.29735e-7 | unset 61 | 44 | 12 |
| learn | 404 | 0 | 1 | 499.17 | 40 | 0 | 0 | 354 | 0 | 0 | 0 | unset 404 | 9 | 40 |
| sampler | 420 | 94 | 1 | 975.81 | 365 | 0 | 0 | 9 | 0 | 0 | 0 | unset 420 | 37 | 365 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 6 | 1 | 0 | 500.61 |  |
| easy | 681 | 9 | 0 | 1016.92 |  |
| industry | 69 | 0 | 0 | 43.51 |  |
| location | 52 | 0 | 0 | 33.64 |  |
| scorer | 713 | 585 | 1 | 526.17 |  |
| worldUncertaintyIndex | 63 | 0 | 0 | 0.28 |  |

## rocket

Coverage: 4067 rows, 2026-11-27T17:02:08.000Z → 2026-12-20T04:30:30.000Z, 22.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1005 | 0 | 1 | 1468.01 | 30 | 0 | 0 | 949 | 0 | 0 | 0 | dry-run 950, fallback-no-table 1, unset 54 | 24 | 30 |
| sampler | 2607 | 102 | 7 | 3330.62 | 2478 | 0 | 0 | 32 | 0 | 0 | 0 | dry-run 2420, fallback-no-table 2, unset 185 | 87 | 2478 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 455 | 3 | 1 | 532.61 | none 2, samples 436 |

## sloth

Coverage: 6866 rows, 2026-11-27T17:03:58.000Z → 2026-12-20T07:12:44.000Z, 22.6 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 182 | 0 | 0 | 99.60 | 0 | 0 | 0 | 148 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 57, unset 10 | 34 | 0 |
| Forests | 1500 | 0 | 1 | 1309.30 | 537 | 0 | 0 | 956 | 0.0132608 | 0.0000130683 | 0.0000110529 | dry-run 58, fallback-ineligible 467, follow 906, unset 69 | 6 | 27 |
| IntelligentDesign | 206 | 0 | 1 | 446.16 | 72 | 0 | 0 | 0 | 0.0000742467 | 2.15124e-7 | 1.77362e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 70, unset 10 | 133 | 44 |
| Lamarck | 371 | 0 | 0 | 323.45 | 25 | 0 | 0 | 339 | 0.000225586 | 5.06047e-7 | 6.61665e-7 | dry-run 34, fallback-ineligible 190, follow 118, unset 29 | 7 | 0 |
| Ockham | 291 | 0 | 1 | 242.65 | 79 | 0 | 0 | 210 | 0.00025423 | 7.08795e-7 | 9.58787e-7 | dry-run 14, fallback-ineligible 106, follow 156, unset 15 | 1 | 4 |
| discovery | 209 | 0 | 0 | 174.86 | 0 | 0 | 69 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 69, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 737 | 18 | 4 | 1002.48 | 673 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 42, unset 70 | 34 | 673 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 240 | 0 | 0 | 47.59 |  |
| exchange | 206 | 0 | 1 | 64.72 |  |
| fx | 216 | 0 | 0 | 75.78 |  |
| industry | 221 | 0 | 0 | 140.89 |  |
| location | 245 | 1 | 1 | 158.81 |  |
| team | 666 | 2 | 2 | 777.41 | none 9, samples 628 |
| team-ID | 213 | 0 | 0 | 149.15 |  |
| team-backprop | 213 | 0 | 0 | 35.76 |  |
| team-discovery | 215 | 0 | 0 | 84.30 | none 106 |
| team-forests | 222 | 0 | 0 | 0.92 |  |
| team-lamarck | 207 | 4 | 0 | 161.76 |  |
| team-ockham | 199 | 0 | 0 | 0.82 |  |
| team-terminal | 227 | 0 | 0 | 14.34 | samples 189 |
