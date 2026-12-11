# Producer return (producer-return-v1)

Generated: 2026-12-11T16:14:12.000Z | GRQ version: 1.2.146 | Window: 28 days | Half-life: 7 days

Coverage: 8981 rows, 2026-11-27T16:56:36.000Z → 2026-12-11T14:58:51.000Z, 13.9 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-11T14:53:02.000Z | 5139 | 0.06 | 0.994434 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 16 |
| Lamarck | 2 | 20 | 8 |
| Backprop | 1 | 10 | 4 |
| Forests | 3 | 30 | 50 |
| Ockham | 1 | 10 | 8 |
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
| Lamarck | 2 | 20 | 15 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 85 |
| Ockham | 1 | 10 | 28 |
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

Follow: not eligible: 13.8 days of ledger coverage (minimum 14)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 13.9 days of ledger coverage (minimum 14)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 13.9 days of ledger coverage (minimum 14)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 929 rows, 2026-11-27T17:45:00.000Z → 2026-12-11T12:03:11.000Z, 13.8 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 72 | 0 | 0 | 43.50 | 0 | 0 | 0 | 49 | 0 | 0 | 0 | dry-run 69, unset 3 | 23 | 0 |
| Forests | 180 | 1 | 1 | 154.10 | 51 | 0 | 0 | 125 | 0.000871049 | 0.00000565264 | 0.00000566707 | dry-run 168, unset 12 | 2 | 2 |
| IntelligentDesign | 57 | 0 | 0 | 135.96 | 29 | 0 | 0 | 0 | 0.000204352 | 0.000001503 | 0.000001503 | dry-run 52, unset 5 | 28 | 22 |
| Lamarck | 113 | 0 | 0 | 95.39 | 12 | 0 | 0 | 99 | 0.0000360192 | 3.77579e-7 | 3.77579e-7 | dry-run 102, unset 11 | 2 | 1 |
| Ockham | 59 | 0 | 0 | 47.52 | 5 | 0 | 0 | 53 | 0.0000179871 | 3.78486e-7 | 3.78486e-7 | dry-run 54, unset 5 | 1 | 1 |
| discovery | 64 | 0 | 0 | 71.47 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 54, unset 10 | 64 | 0 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 67 | 67 | 0 | 7.47 |  |
| actualsValidation | 61 | 49 | 0 | 2.36 |  |
| fxDaily | 60 | 0 | 0 | 2.98 |  |
| quality | 69 | 8 | 1 | 56.00 | none 12 |
| snapshot | 60 | 0 | 0 | 14.26 | none 60 |
| validation | 67 | 0 | 1 | 346.43 |  |

## other

Coverage: 1561 rows, 2026-11-27T16:56:36.000Z → 2026-12-11T10:47:38.000Z, 13.7 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 46 | 0 | 0 | 68.64 | 13 | 0 | 0 | 0 | 0.000013837 | 2.01599e-7 | 2.01599e-7 | unset 46 | 33 | 8 |
| learn | 246 | 0 | 1 | 308.40 | 21 | 0 | 0 | 215 | 0 | 0 | 0 | unset 246 | 9 | 21 |
| sampler | 286 | 85 | 1 | 624.96 | 248 | 0 | 0 | 6 | 0 | 0 | 0 | unset 286 | 26 | 248 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 3 | 0 | 0 | 287.53 |  |
| easy | 417 | 4 | 0 | 625.50 |  |
| industry | 52 | 0 | 0 | 32.81 |  |
| location | 32 | 0 | 0 | 20.72 |  |
| scorer | 433 | 402 | 1 | 320.36 |  |
| worldUncertaintyIndex | 46 | 0 | 0 | 0.19 |  |

## rocket

Coverage: 2462 rows, 2026-11-27T17:02:08.000Z → 2026-12-11T14:53:02.000Z, 13.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 606 | 0 | 1 | 892.29 | 17 | 0 | 0 | 564 | 0 | 0 | 0 | dry-run 551, fallback-no-table 1, unset 54 | 24 | 17 |
| sampler | 1577 | 102 | 7 | 2049.44 | 1458 | 0 | 0 | 24 | 0 | 0 | 0 | dry-run 1391, fallback-no-table 1, unset 185 | 85 | 1458 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 279 | 2 | 1 | 327.71 | samples 263 |

## sloth

Coverage: 4029 rows, 2026-11-27T17:03:58.000Z → 2026-12-11T14:58:51.000Z, 13.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 122 | 0 | 0 | 69.91 | 0 | 0 | 0 | 95 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 97, unset 10 | 27 | 0 |
| Forests | 582 | 0 | 0 | 509.29 | 198 | 0 | 0 | 378 | 0.00324744 | 0.00000637642 | 0.00000637642 | dry-run 58, fallback-ineligible 455, unset 69 | 6 | 11 |
| IntelligentDesign | 128 | 0 | 1 | 274.44 | 30 | 0 | 0 | 0 | 0.0000464005 | 1.69076e-7 | 1.69974e-7 | dry-run 13, fallback-ineligible 105, unset 10 | 97 | 10 |
| Lamarck | 248 | 0 | 0 | 221.06 | 16 | 0 | 0 | 225 | 0.000160971 | 7.28165e-7 | 7.28165e-7 | dry-run 34, fallback-ineligible 185, unset 29 | 7 | 0 |
| Ockham | 128 | 0 | 1 | 106.57 | 34 | 0 | 0 | 92 | 0.000185761 | 0.00000174302 | 0.00000174743 | dry-run 14, fallback-ineligible 99, unset 15 | 1 | 3 |
| discovery | 137 | 0 | 0 | 150.07 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 110, unset 15 | 137 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 671 | 18 | 4 | 916.60 | 610 | 0 | 0 | 22 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 534, unset 70 | 34 | 610 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 140 | 0 | 0 | 27.97 |  |
| exchange | 125 | 0 | 1 | 31.64 |  |
| fx | 123 | 0 | 0 | 45.43 |  |
| industry | 126 | 0 | 0 | 80.59 |  |
| location | 148 | 1 | 1 | 95.90 |  |
| team | 395 | 2 | 2 | 466.02 | none 6, samples 367 |
| team-ID | 126 | 0 | 0 | 87.10 |  |
| team-backprop | 120 | 0 | 0 | 19.28 |  |
| team-discovery | 127 | 0 | 0 | 49.66 | none 18 |
| team-forests | 135 | 0 | 0 | 0.54 |  |
| team-lamarck | 122 | 0 | 0 | 95.61 |  |
| team-ockham | 114 | 0 | 0 | 0.46 |  |
| team-terminal | 133 | 0 | 0 | 8.76 | samples 110 |
