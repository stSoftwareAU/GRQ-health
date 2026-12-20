# Producer return (producer-return-v1)

Generated: 2026-12-20T14:34:24.000Z | GRQ version: 1.2.202 | Window: 28 days | Half-life: 7 days

Coverage: 15116 rows, 2026-11-27T16:56:36.000Z → 2026-12-20T13:17:47.000Z, 22.8 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 7.01 | 0.49942 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-20T13:17:47.000Z | 2819 | 0.05 | 0.994745 |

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
| IntelligentDesign | 1 | 10 | 7 |
| Lamarck | 2 | 20 | 12 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 102 |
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

Follow: eligible: 22.533402777777777 days of ledger coverage, 17 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 22.844201388888887 days of ledger coverage, 17 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 22.80203703703704 days of ledger coverage, 17 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 9 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 10 | 0 | 4462.84 | 0 |

Follow share in the after-window: 1451 of 1590 producer runs (91.3%)

## elephant

Coverage: 1539 rows, 2026-11-27T17:45:00.000Z → 2026-12-20T06:33:06.000Z, 22.5 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 124 | 0 | 0 | 73.87 | 0 | 0 | 0 | 87 | 0 | 0 | 0 | dry-run 121, unset 3 | 37 | 0 |
| Forests | 306 | 1 | 1 | 268.27 | 100 | 0 | 0 | 202 | 0.0025054 | 0.0000156445 | 0.0000108874 | dry-run 294, unset 12 | 2 | 4 |
| IntelligentDesign | 101 | 0 | 1 | 231.60 | 60 | 0 | 0 | 0 | 0.000242288 | 3.82009e-7 | 8.82041e-7 | dry-run 96, unset 5 | 40 | 46 |
| Lamarck | 198 | 0 | 0 | 168.23 | 19 | 0 | 0 | 177 | 0.000110766 | 9.2369e-7 | 7.2317e-7 | dry-run 187, unset 11 | 2 | 1 |
| Ockham | 83 | 0 | 0 | 66.69 | 9 | 0 | 0 | 73 | 0.000019021 | 6.07672e-8 | 2.39884e-7 | dry-run 78, unset 5 | 1 | 1 |
| discovery | 100 | 0 | 0 | 83.36 | 0 | 0 | 33 | 0 | 0 | 0 | 0 | dry-run 90, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 99 | 99 | 0 | 12.09 |  |
| actualsValidation | 97 | 49 | 0 | 6.79 |  |
| fxDaily | 111 | 0 | 0 | 5.45 |  |
| quality | 102 | 13 | 1 | 87.35 | none 24 |
| snapshot | 107 | 0 | 0 | 25.59 | none 63, skipped 44 |
| validation | 111 | 0 | 1 | 577.15 |  |

## other

Coverage: 2505 rows, 2026-11-27T16:56:36.000Z → 2026-12-20T11:19:53.000Z, 22.8 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 62 | 0 | 0 | 94.03 | 17 | 0 | 0 | 0 | 0.000013837 | 0 | 1.26392e-7 | unset 62 | 45 | 12 |
| learn | 409 | 0 | 1 | 506.86 | 40 | 0 | 0 | 359 | 0 | 0 | 0 | unset 409 | 9 | 40 |
| sampler | 424 | 94 | 1 | 982.25 | 369 | 0 | 0 | 9 | 0 | 0 | 0 | unset 424 | 37 | 369 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 7 | 1 | 0 | 545.98 |  |
| easy | 693 | 9 | 0 | 1033.57 |  |
| industry | 69 | 0 | 0 | 43.51 |  |
| location | 53 | 0 | 0 | 34.28 |  |
| scorer | 725 | 585 | 1 | 533.90 |  |
| worldUncertaintyIndex | 63 | 0 | 0 | 0.28 |  |

## rocket

Coverage: 4137 rows, 2026-11-27T17:02:08.000Z → 2026-12-20T13:17:47.000Z, 22.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1022 | 0 | 1 | 1490.63 | 30 | 0 | 0 | 966 | 0 | 0 | 0 | dry-run 967, fallback-no-table 1, unset 54 | 24 | 30 |
| sampler | 2653 | 102 | 8 | 3387.11 | 2523 | 0 | 0 | 32 | 0 | 0 | 0 | dry-run 2466, fallback-no-table 2, unset 185 | 87 | 2523 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 462 | 3 | 1 | 540.76 | none 2, samples 443 |

## sloth

Coverage: 6935 rows, 2026-11-27T17:03:58.000Z → 2026-12-20T12:18:54.000Z, 22.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 186 | 0 | 0 | 102.24 | 0 | 0 | 0 | 152 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 61, unset 10 | 34 | 0 |
| Forests | 1520 | 0 | 1 | 1325.90 | 540 | 0 | 0 | 973 | 0.0132764 | 0.0000127606 | 0.0000109158 | dry-run 58, fallback-ineligible 467, follow 926, unset 69 | 6 | 27 |
| IntelligentDesign | 207 | 0 | 1 | 448.84 | 72 | 0 | 0 | 0 | 0.0000742467 | 2.10755e-7 | 1.76141e-7 | dry-run 13, fallback-ineligible 112, fallback-no-table 1, follow 71, unset 10 | 134 | 44 |
| Lamarck | 373 | 0 | 0 | 325.09 | 25 | 0 | 0 | 341 | 0.000225586 | 4.95763e-7 | 6.54842e-7 | dry-run 34, fallback-ineligible 190, follow 120, unset 29 | 7 | 0 |
| Ockham | 294 | 0 | 1 | 245.26 | 81 | 0 | 0 | 211 | 0.000260036 | 7.502e-7 | 9.74766e-7 | dry-run 14, fallback-ineligible 106, follow 159, unset 15 | 1 | 4 |
| discovery | 211 | 0 | 0 | 175.64 | 0 | 0 | 71 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 71, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 737 | 18 | 4 | 1002.48 | 673 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 42, unset 70 | 34 | 673 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 243 | 0 | 0 | 48.09 |  |
| exchange | 209 | 0 | 1 | 66.32 |  |
| fx | 218 | 0 | 0 | 76.56 |  |
| industry | 222 | 0 | 0 | 141.47 |  |
| location | 246 | 1 | 1 | 159.47 |  |
| team | 677 | 2 | 2 | 790.66 | none 9, samples 639 |
| team-ID | 216 | 0 | 0 | 151.37 |  |
| team-backprop | 214 | 0 | 0 | 36.01 |  |
| team-discovery | 217 | 0 | 0 | 85.23 | none 108 |
| team-forests | 223 | 0 | 0 | 0.92 |  |
| team-lamarck | 211 | 4 | 0 | 165.02 |  |
| team-ockham | 203 | 0 | 0 | 0.84 |  |
| team-terminal | 228 | 0 | 0 | 14.39 | samples 190 |
