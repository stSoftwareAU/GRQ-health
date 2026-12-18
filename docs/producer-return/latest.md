# Producer return (producer-return-v1)

Generated: 2026-12-18T04:39:24.000Z | GRQ version: 1.2.194 | Window: 28 days | Half-life: 7 days

Coverage: 13426 rows, 2026-11-27T16:56:36.000Z → 2026-12-18T03:49:04.000Z, 20.5 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 4.60 | 0.634225 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-18T03:49:04.000Z | 1800 | 0.03 | 0.996545 |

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
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 57 |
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

Follow: eligible: 20.130659722222223 days of ledger coverage, 15 dated history files with derived weights, verdict pending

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

Follow: eligible: 20.44798611111111 days of ledger coverage, 15 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 7 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 8 | 0 | 3299.51 | 0 |

Follow share in the after-window: 1035 of 1173 producer runs (88.2%)

## elephant

Coverage: 1363 rows, 2026-11-27T17:45:00.000Z → 2026-12-17T20:53:09.000Z, 20.1 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 110 | 0 | 0 | 64.80 | 0 | 0 | 0 | 77 | 0 | 0 | 0 | dry-run 107, unset 3 | 33 | 0 |
| Forests | 272 | 1 | 1 | 238.10 | 79 | 0 | 0 | 189 | 0.00234101 | 0.00002105 | 0.0000111969 | dry-run 260, unset 12 | 2 | 3 |
| IntelligentDesign | 85 | 0 | 0 | 196.92 | 47 | 0 | 0 | 0 | 0.000237401 | 5.79617e-7 | 0.00000113714 | dry-run 80, unset 5 | 38 | 36 |
| Lamarck | 172 | 0 | 0 | 146.48 | 18 | 0 | 0 | 152 | 0.0000971091 | 0.00000111841 | 7.14897e-7 | dry-run 161, unset 11 | 2 | 1 |
| Ockham | 76 | 0 | 0 | 60.71 | 7 | 0 | 0 | 68 | 0.0000182034 | 1.96076e-8 | 2.73497e-7 | dry-run 71, unset 5 | 1 | 1 |
| discovery | 86 | 0 | 0 | 80.21 | 0 | 0 | 19 | 0 | 0 | 0 | 0 | dry-run 76, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 88 | 88 | 0 | 10.09 |  |
| actualsValidation | 92 | 49 | 0 | 6.18 |  |
| fxDaily | 96 | 0 | 0 | 4.93 |  |
| quality | 94 | 13 | 1 | 78.64 | none 20 |
| snapshot | 91 | 0 | 0 | 22.04 | none 63, skipped 28 |
| validation | 101 | 0 | 1 | 522.93 |  |

## other

Coverage: 2257 rows, 2026-11-27T16:56:36.000Z → 2026-12-18T02:50:06.000Z, 20.4 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 55 | 0 | 0 | 84.70 | 16 | 0 | 0 | 0 | 0.000013837 | 0 | 1.5676e-7 | unset 55 | 39 | 11 |
| learn | 367 | 0 | 1 | 450.57 | 36 | 0 | 0 | 321 | 0 | 0 | 0 | unset 367 | 9 | 36 |
| sampler | 386 | 89 | 1 | 887.65 | 335 | 0 | 0 | 8 | 0 | 0 | 0 | unset 386 | 35 | 335 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 5 | 1 | 0 | 437.31 |  |
| easy | 621 | 9 | 0 | 930.30 |  |
| industry | 66 | 0 | 0 | 41.74 |  |
| location | 51 | 0 | 0 | 32.99 |  |
| scorer | 647 | 585 | 1 | 477.62 |  |
| worldUncertaintyIndex | 59 | 0 | 0 | 0.26 |  |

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

Coverage: 6125 rows, 2026-11-27T17:03:58.000Z → 2026-12-18T03:49:04.000Z, 20.4 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 163 | 0 | 0 | 88.37 | 0 | 0 | 0 | 133 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 38, unset 10 | 30 | 0 |
| Forests | 1249 | 0 | 0 | 1096.47 | 404 | 0 | 0 | 839 | 0.0123131 | 0.0000173875 | 0.0000123451 | dry-run 58, fallback-ineligible 467, follow 655, unset 69 | 6 | 17 |
| IntelligentDesign | 188 | 0 | 1 | 404.03 | 63 | 0 | 0 | 0 | 0.0000608025 | 1.6495e-7 | 1.52608e-7 | dry-run 13, fallback-ineligible 112, follow 53, unset 10 | 124 | 38 |
| Lamarck | 335 | 0 | 0 | 293.66 | 25 | 0 | 0 | 303 | 0.000225586 | 8.13163e-7 | 7.72106e-7 | dry-run 34, fallback-ineligible 190, follow 82, unset 29 | 7 | 0 |
| Ockham | 257 | 0 | 1 | 213.33 | 62 | 0 | 0 | 193 | 0.000234483 | 7.25142e-7 | 0.0000010461 | dry-run 14, fallback-ineligible 106, follow 122, unset 15 | 1 | 4 |
| discovery | 192 | 0 | 0 | 171.26 | 0 | 0 | 52 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 52, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 727 | 18 | 4 | 989.76 | 663 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 32, unset 70 | 34 | 663 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 212 | 0 | 0 | 42.11 |  |
| exchange | 187 | 0 | 1 | 54.92 |  |
| fx | 195 | 0 | 0 | 69.37 |  |
| industry | 197 | 0 | 0 | 125.63 |  |
| location | 217 | 1 | 1 | 140.66 |  |
| team | 606 | 2 | 2 | 708.31 | none 8, samples 570 |
| team-ID | 189 | 0 | 0 | 131.84 |  |
| team-backprop | 188 | 0 | 0 | 31.01 |  |
| team-discovery | 188 | 0 | 0 | 74.19 | none 79 |
| team-forests | 199 | 0 | 0 | 0.82 |  |
| team-lamarck | 187 | 4 | 0 | 145.49 |  |
| team-ockham | 170 | 0 | 0 | 0.69 |  |
| team-terminal | 199 | 0 | 0 | 12.62 | samples 164 |
