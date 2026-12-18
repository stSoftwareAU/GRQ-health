# Producer return (producer-return-v1)

Generated: 2026-12-18T05:12:53.000Z | GRQ version: 1.2.194 | Window: 28 days | Half-life: 7 days

Coverage: 13478 rows, 2026-11-27T16:56:36.000Z → 2026-12-18T04:22:55.000Z, 20.5 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 4.62 | 0.632767 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-18T04:22:55.000Z | 1833 | 0.03 | 0.99657 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 10 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 4 |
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
| Forests | 4 | 40 | 103 |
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

Follow: eligible: 20.403587962962963 days of ledger coverage, 15 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 20.41318287037037 days of ledger coverage, 15 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 20.471493055555555 days of ledger coverage, 15 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 7 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 8 | 0 | 3334.05 | 0 |

Follow share in the after-window: 1049 of 1187 producer runs (88.4%)

## elephant

Coverage: 1375 rows, 2026-11-27T17:45:00.000Z → 2026-12-18T03:26:10.000Z, 20.4 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 110 | 0 | 0 | 64.80 | 0 | 0 | 0 | 77 | 0 | 0 | 0 | dry-run 107, unset 3 | 33 | 0 |
| Forests | 275 | 1 | 1 | 240.60 | 82 | 0 | 0 | 189 | 0.00241974 | 0.0000214888 | 0.0000114955 | dry-run 263, unset 12 | 2 | 3 |
| IntelligentDesign | 87 | 0 | 0 | 200.20 | 49 | 0 | 0 | 0 | 0.000239758 | 5.89626e-7 | 0.00000112722 | dry-run 82, unset 5 | 38 | 37 |
| Lamarck | 174 | 0 | 0 | 148.09 | 18 | 0 | 0 | 154 | 0.0000971091 | 0.00000106643 | 7.04403e-7 | dry-run 163, unset 11 | 2 | 1 |
| Ockham | 76 | 0 | 0 | 60.71 | 7 | 0 | 0 | 68 | 0.0000182034 | 1.96076e-8 | 2.73344e-7 | dry-run 71, unset 5 | 1 | 1 |
| discovery | 86 | 0 | 0 | 80.21 | 0 | 0 | 19 | 0 | 0 | 0 | 0 | dry-run 76, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 88 | 88 | 0 | 10.09 |  |
| actualsValidation | 92 | 49 | 0 | 6.18 |  |
| fxDaily | 98 | 0 | 0 | 4.95 |  |
| quality | 96 | 13 | 1 | 80.22 | none 21 |
| snapshot | 92 | 0 | 0 | 22.20 | none 63, skipped 29 |
| validation | 101 | 0 | 1 | 522.93 |  |

## other

Coverage: 2270 rows, 2026-11-27T16:56:36.000Z → 2026-12-18T04:01:55.000Z, 20.5 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 57 | 0 | 0 | 86.97 | 17 | 0 | 0 | 0 | 0.000013837 | 0 | 1.50627e-7 | unset 57 | 40 | 12 |
| learn | 373 | 0 | 1 | 458.12 | 36 | 0 | 0 | 327 | 0 | 0 | 0 | unset 373 | 9 | 36 |
| sampler | 390 | 89 | 1 | 893.74 | 339 | 0 | 0 | 8 | 0 | 0 | 0 | unset 390 | 35 | 339 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 5 | 1 | 0 | 437.31 |  |
| easy | 621 | 9 | 0 | 930.30 |  |
| industry | 66 | 0 | 0 | 41.74 |  |
| location | 51 | 0 | 0 | 32.99 |  |
| scorer | 647 | 585 | 1 | 477.62 |  |
| worldUncertaintyIndex | 60 | 0 | 0 | 0.26 |  |

## rocket

Coverage: 3681 rows, 2026-11-27T17:02:08.000Z → 2026-12-18T02:57:07.000Z, 20.4 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 903 | 0 | 1 | 1318.93 | 29 | 0 | 0 | 848 | 0 | 0 | 0 | dry-run 848, fallback-no-table 1, unset 54 | 24 | 29 |
| sampler | 2365 | 102 | 7 | 3029.08 | 2241 | 0 | 0 | 28 | 0 | 0 | 0 | dry-run 2178, fallback-no-table 2, unset 185 | 86 | 2241 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 413 | 3 | 1 | 483.69 | none 2, samples 394 |

## sloth

Coverage: 6152 rows, 2026-11-27T17:03:58.000Z → 2026-12-18T04:22:55.000Z, 20.5 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 165 | 0 | 0 | 89.13 | 0 | 0 | 0 | 135 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 40, unset 10 | 30 | 0 |
| Forests | 1256 | 0 | 0 | 1102.42 | 407 | 0 | 0 | 843 | 0.0123612 | 0.000017259 | 0.0000123214 | dry-run 58, fallback-ineligible 467, follow 662, unset 69 | 6 | 17 |
| IntelligentDesign | 188 | 0 | 1 | 404.03 | 63 | 0 | 0 | 0 | 0.0000608025 | 1.6495e-7 | 1.52617e-7 | dry-run 13, fallback-ineligible 112, follow 53, unset 10 | 124 | 38 |
| Lamarck | 339 | 0 | 0 | 296.91 | 25 | 0 | 0 | 307 | 0.000225586 | 7.62723e-7 | 7.60056e-7 | dry-run 34, fallback-ineligible 190, follow 86, unset 29 | 7 | 0 |
| Ockham | 257 | 0 | 1 | 213.33 | 62 | 0 | 0 | 193 | 0.000234483 | 7.25142e-7 | 0.0000010458 | dry-run 14, fallback-ineligible 106, follow 122, unset 15 | 1 | 4 |
| discovery | 192 | 0 | 0 | 171.26 | 0 | 0 | 52 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 52, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 728 | 18 | 4 | 991.03 | 664 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 33, unset 70 | 34 | 664 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 212 | 0 | 0 | 42.11 |  |
| exchange | 188 | 0 | 1 | 55.37 |  |
| fx | 196 | 0 | 0 | 69.71 |  |
| industry | 197 | 0 | 0 | 125.63 |  |
| location | 220 | 1 | 1 | 142.60 |  |
| team | 606 | 2 | 2 | 708.31 | none 8, samples 570 |
| team-ID | 191 | 0 | 0 | 133.38 |  |
| team-backprop | 188 | 0 | 0 | 31.01 |  |
| team-discovery | 189 | 0 | 0 | 74.58 | none 80 |
| team-forests | 199 | 0 | 0 | 0.82 |  |
| team-lamarck | 187 | 4 | 0 | 145.49 |  |
| team-ockham | 171 | 0 | 0 | 0.69 |  |
| team-terminal | 203 | 0 | 0 | 12.86 | samples 167 |
