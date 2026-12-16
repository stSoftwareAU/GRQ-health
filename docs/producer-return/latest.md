# Producer return (producer-return-v1)

Generated: 2026-12-16T01:43:45.000Z | GRQ version: 1.2.170 | Window: 28 days | Half-life: 7 days

Coverage: 11976 rows, 2026-11-27T16:56:36.000Z → 2026-12-16T00:46:51.000Z, 18.3 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 2.48 | 0.782524 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-16T00:46:51.000Z | 929 | 0.04 | 0.996095 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 5 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 11 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 56 |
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
| Lamarck | 2 | 20 | 14 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 100 |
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

Follow: eligible: 18.040405092592593 days of ledger coverage, 13 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 18.292395833333334 days of ledger coverage, 13 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 18.32144675925926 days of ledger coverage, 13 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 5 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 6 | 0 | 2326.57 | 0 |

Follow share in the after-window: 657 of 795 producer runs (82.6%)

## elephant

Coverage: 1230 rows, 2026-11-27T17:45:00.000Z → 2026-12-15T18:43:11.000Z, 18.0 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 101 | 0 | 0 | 59.97 | 0 | 0 | 0 | 70 | 0 | 0 | 0 | dry-run 98, unset 3 | 31 | 0 |
| Forests | 239 | 1 | 1 | 208.70 | 66 | 0 | 0 | 169 | 0.00174154 | 0.000021755 | 0.00000882731 | dry-run 227, unset 12 | 2 | 2 |
| IntelligentDesign | 78 | 0 | 0 | 183.11 | 42 | 0 | 0 | 0 | 0.000212875 | 0 | 0.00000111515 | dry-run 73, unset 5 | 36 | 32 |
| Lamarck | 155 | 0 | 0 | 131.65 | 15 | 0 | 0 | 138 | 0.0000601852 | 0 | 4.40562e-7 | dry-run 144, unset 11 | 2 | 1 |
| Ockham | 69 | 0 | 0 | 54.87 | 6 | 0 | 0 | 62 | 0.0000181708 | 3.53681e-8 | 3.23698e-7 | dry-run 64, unset 5 | 1 | 1 |
| discovery | 83 | 0 | 0 | 79.43 | 0 | 0 | 16 | 0 | 0 | 0 | 0 | dry-run 73, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 78 | 78 | 0 | 8.84 |  |
| actualsValidation | 84 | 49 | 0 | 5.17 |  |
| fxDaily | 86 | 0 | 0 | 4.25 |  |
| quality | 86 | 12 | 1 | 68.52 | none 17 |
| snapshot | 82 | 0 | 0 | 19.90 | none 63, skipped 19 |
| validation | 89 | 0 | 1 | 460.15 |  |

## other

Coverage: 2042 rows, 2026-11-27T16:56:36.000Z → 2026-12-16T00:28:05.000Z, 18.3 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 53 | 0 | 0 | 82.30 | 14 | 0 | 0 | 0 | 0.000013837 | 0 | 1.66007e-7 | unset 53 | 39 | 9 |
| learn | 333 | 0 | 1 | 410.20 | 32 | 0 | 0 | 291 | 0 | 0 | 0 | unset 333 | 9 | 32 |
| sampler | 359 | 87 | 1 | 812.24 | 312 | 0 | 0 | 7 | 0 | 0 | 0 | unset 359 | 32 | 312 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 5 | 1 | 0 | 437.31 |  |
| easy | 549 | 7 | 0 | 823.42 |  |
| industry | 64 | 0 | 0 | 40.49 |  |
| location | 44 | 0 | 0 | 28.44 |  |
| scorer | 581 | 537 | 1 | 428.88 |  |
| worldUncertaintyIndex | 54 | 0 | 0 | 0.24 |  |

## rocket

Coverage: 3285 rows, 2026-11-27T17:02:08.000Z → 2026-12-16T00:03:11.000Z, 18.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 800 | 0 | 1 | 1171.13 | 26 | 0 | 0 | 748 | 0 | 0 | 0 | dry-run 745, fallback-no-table 1, unset 54 | 24 | 26 |
| sampler | 2114 | 102 | 7 | 2719.09 | 1991 | 0 | 0 | 27 | 0 | 0 | 0 | dry-run 1927, fallback-no-table 2, unset 185 | 86 | 1991 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 371 | 3 | 1 | 434.92 | none 2, samples 352 |

## sloth

Coverage: 5419 rows, 2026-11-27T17:03:58.000Z → 2026-12-16T00:46:51.000Z, 18.3 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 147 | 0 | 0 | 79.96 | 0 | 0 | 0 | 120 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 22, unset 10 | 27 | 0 |
| Forests | 1000 | 0 | 0 | 880.86 | 308 | 0 | 0 | 686 | 0.00866767 | 0.0000178824 | 0.000010329 | dry-run 58, fallback-ineligible 467, follow 406, unset 69 | 6 | 15 |
| IntelligentDesign | 173 | 0 | 1 | 373.74 | 53 | 0 | 0 | 0 | 0.000057034 | 1.86477e-7 | 1.54581e-7 | dry-run 13, fallback-ineligible 112, follow 38, unset 10 | 119 | 29 |
| Lamarck | 307 | 0 | 0 | 270.40 | 25 | 0 | 0 | 275 | 0.000225586 | 0.00000154542 | 8.52333e-7 | dry-run 34, fallback-ineligible 190, follow 54, unset 29 | 7 | 0 |
| Ockham | 218 | 0 | 1 | 180.63 | 50 | 0 | 0 | 166 | 0.000191633 | 1.04728e-7 | 0.00000102005 | dry-run 14, fallback-ineligible 106, follow 83, unset 15 | 1 | 4 |
| discovery | 172 | 0 | 0 | 167.50 | 0 | 0 | 32 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 32, unset 15 | 140 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | n/a | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 717 | 18 | 4 | 976.29 | 654 | 0 | 0 | 24 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 22, unset 70 | 34 | 654 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 192 | 0 | 0 | 38.32 |  |
| exchange | 169 | 0 | 1 | 44.67 |  |
| fx | 175 | 0 | 0 | 63.48 |  |
| industry | 172 | 0 | 0 | 109.61 |  |
| location | 198 | 1 | 1 | 128.34 |  |
| team | 540 | 2 | 2 | 631.79 | none 7, samples 505 |
| team-ID | 167 | 0 | 0 | 116.10 |  |
| team-backprop | 160 | 0 | 0 | 25.98 |  |
| team-discovery | 160 | 0 | 0 | 62.91 | none 51 |
| team-forests | 180 | 0 | 0 | 0.73 |  |
| team-lamarck | 168 | 4 | 0 | 130.00 |  |
| team-ockham | 150 | 0 | 0 | 0.61 |  |
| team-terminal | 175 | 0 | 0 | 10.93 | samples 142 |
