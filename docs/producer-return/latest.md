# Producer return (producer-return-v1)

Generated: 2026-12-18T17:44:20.000Z | GRQ version: 1.2.196 | Window: 28 days | Half-life: 7 days

Coverage: 13804 rows, 2026-11-27T16:56:36.000Z → 2026-12-18T16:22:19.000Z, 21.0 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-13T14:17:31.000Z | 6006 | 5.14 | 0.6009 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-18T16:22:19.000Z | 2037 | 0.06 | 0.994376 |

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

Follow: eligible: 20.772569444444443 days of ledger coverage, 15 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 20.972349537037037 days of ledger coverage, 15 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 20.944363425925925 days of ledger coverage, 15 dated history files with derived weights, verdict pending

Verdict: pending (computed) — after-window incomplete: 7 of 14 whole days have elapsed since the switch day 2026-12-11

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 8 | 0 | 3573.84 | 0 |

Follow share in the after-window: 1129 of 1267 producer runs (89.1%)

## elephant

Coverage: 1408 rows, 2026-11-27T17:45:00.000Z → 2026-12-18T12:17:30.000Z, 20.8 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 114 | 0 | 0 | 67.35 | 0 | 0 | 0 | 81 | 0 | 0 | 0 | dry-run 111, unset 3 | 33 | 0 |
| Forests | 281 | 1 | 1 | 245.88 | 85 | 0 | 0 | 192 | 0.00244169 | 0.0000200747 | 0.0000114376 | dry-run 269, unset 12 | 2 | 3 |
| IntelligentDesign | 91 | 0 | 0 | 209.50 | 53 | 0 | 0 | 0 | 0.000240849 | 5.09601e-7 | 0.00000105592 | dry-run 86, unset 5 | 38 | 40 |
| Lamarck | 179 | 0 | 0 | 152.36 | 18 | 0 | 0 | 159 | 0.0000971091 | 9.49464e-7 | 6.82073e-7 | dry-run 168, unset 11 | 2 | 1 |
| Ockham | 79 | 0 | 0 | 63.19 | 8 | 0 | 0 | 70 | 0.0000182067 | 1.62511e-8 | 2.54753e-7 | dry-run 74, unset 5 | 1 | 1 |
| discovery | 91 | 0 | 0 | 81.29 | 0 | 0 | 24 | 0 | 0 | 0 | 0 | dry-run 81, unset 10 | 67 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 89 | 89 | 0 | 10.40 |  |
| actualsValidation | 93 | 49 | 0 | 6.27 |  |
| fxDaily | 100 | 0 | 0 | 4.99 |  |
| quality | 96 | 13 | 1 | 80.22 | none 21 |
| snapshot | 94 | 0 | 0 | 22.74 | none 63, skipped 31 |
| validation | 101 | 0 | 1 | 522.93 |  |

## other

Coverage: 2307 rows, 2026-11-27T16:56:36.000Z → 2026-12-18T12:21:24.000Z, 20.8 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 57 | 0 | 0 | 86.97 | 17 | 0 | 0 | 0 | 0.000013837 | 0 | 1.4952e-7 | unset 57 | 40 | 12 |
| learn | 379 | 0 | 1 | 466.14 | 37 | 0 | 0 | 332 | 0 | 0 | 0 | unset 379 | 9 | 37 |
| sampler | 396 | 90 | 1 | 914.17 | 343 | 0 | 0 | 8 | 0 | 0 | 0 | unset 396 | 36 | 343 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 6 | 1 | 0 | 500.61 |  |
| easy | 633 | 9 | 0 | 947.22 |  |
| industry | 66 | 0 | 0 | 41.74 |  |
| location | 52 | 0 | 0 | 33.64 |  |
| scorer | 657 | 585 | 1 | 485.78 |  |
| worldUncertaintyIndex | 61 | 0 | 0 | 0.27 |  |

## rocket

Coverage: 3773 rows, 2026-11-27T17:02:08.000Z → 2026-12-18T16:22:19.000Z, 21.0 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 924 | 0 | 1 | 1350.17 | 29 | 0 | 0 | 869 | 0 | 0 | 0 | dry-run 869, fallback-no-table 1, unset 54 | 24 | 29 |
| sampler | 2429 | 102 | 7 | 3110.62 | 2304 | 0 | 0 | 29 | 0 | 0 | 0 | dry-run 2242, fallback-no-table 2, unset 185 | 86 | 2304 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 420 | 3 | 1 | 491.84 | none 2, samples 401 |

## sloth

Coverage: 6316 rows, 2026-11-27T17:03:58.000Z → 2026-12-18T15:43:51.000Z, 20.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 169 | 0 | 0 | 91.33 | 0 | 0 | 0 | 138 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 100, follow 44, unset 10 | 31 | 0 |
| Forests | 1310 | 0 | 0 | 1148.21 | 438 | 0 | 0 | 866 | 0.0126011 | 0.0000161033 | 0.0000120701 | dry-run 58, fallback-ineligible 467, follow 716, unset 69 | 6 | 22 |
| IntelligentDesign | 194 | 0 | 1 | 417.54 | 68 | 0 | 0 | 0 | 0.0000710681 | 2.44646e-7 | 1.80956e-7 | dry-run 13, fallback-ineligible 112, follow 59, unset 10 | 125 | 42 |
| Lamarck | 346 | 0 | 0 | 302.69 | 25 | 0 | 0 | 314 | 0.000225586 | 6.86845e-7 | 7.38747e-7 | dry-run 34, fallback-ineligible 190, follow 93, unset 29 | 7 | 0 |
| Ockham | 261 | 0 | 1 | 216.75 | 63 | 0 | 0 | 196 | 0.0002371 | 7.27139e-7 | 0.00000103342 | dry-run 14, fallback-ineligible 106, follow 126, unset 15 | 1 | 4 |
| discovery | 195 | 0 | 0 | 171.63 | 0 | 0 | 55 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 113, follow 55, unset 15 | 140 | 0 |
| discoveryReplay | 80 | 0 | 0 | 7.91 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, follow 1, unset 10 | 79 | 0 |
| sampler | 730 | 18 | 4 | 993.55 | 666 | 0 | 0 | 25 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 558, follow 35, unset 70 | 34 | 666 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 219 | 0 | 0 | 43.59 |  |
| exchange | 193 | 0 | 1 | 57.78 |  |
| fx | 199 | 0 | 0 | 70.52 |  |
| industry | 199 | 0 | 0 | 126.90 |  |
| location | 228 | 1 | 1 | 147.77 |  |
| team | 617 | 2 | 2 | 721.13 | none 8, samples 581 |
| team-ID | 196 | 0 | 0 | 137.08 |  |
| team-backprop | 198 | 0 | 0 | 32.55 |  |
| team-discovery | 198 | 0 | 0 | 77.58 | none 89 |
| team-forests | 204 | 0 | 0 | 0.84 |  |
| team-lamarck | 191 | 4 | 0 | 148.73 |  |
| team-ockham | 179 | 0 | 0 | 0.72 |  |
| team-terminal | 210 | 0 | 0 | 13.28 | samples 174 |
