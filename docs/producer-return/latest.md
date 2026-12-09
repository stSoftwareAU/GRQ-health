# Producer return (producer-return-v1)

Generated: 2026-12-09T14:03:03.000Z | GRQ version: 1.2.137 | Window: 28 days | Half-life: 7 days

Coverage: 7689 rows, 2026-11-27T16:56:36.000Z → 2026-12-09T12:31:56.000Z, 11.8 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-09T12:31:56.000Z | 4385 | 0.06 | 0.993754 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 17 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 50 |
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
| Lamarck | 2 | 20 | 15 |
| Backprop | 1 | 10 | 6 |
| Forests | 4 | 40 | 88 |
| Ockham | 1 | 10 | 25 |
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

Follow: not eligible: 11.6 days of ledger coverage (minimum 14); 6 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 11.8 days of ledger coverage (minimum 14); 6 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 11.8 days of ledger coverage (minimum 14); 6 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 798 rows, 2026-11-27T17:45:00.000Z → 2026-12-09T07:32:39.000Z, 11.6 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 68 | 0 | 0 | 40.54 | 0 | 0 | 0 | 0 | dry-run 65, unset 3 | 21 | 0 |
| Forests | 153 | 1 | 1 | 131.81 | 51 | 0.000871049 | 0.00000660833 | 0.00000662647 | dry-run 141, unset 12 | 2 | 2 |
| IntelligentDesign | 46 | 0 | 0 | 112.42 | 23 | 0.000204352 | 0.00000181774 | 0.00000181774 | dry-run 41, unset 5 | 23 | 16 |
| Lamarck | 103 | 0 | 0 | 86.93 | 12 | 0.0000360192 | 4.14342e-7 | 4.14342e-7 | dry-run 92, unset 11 | 2 | 1 |
| Ockham | 53 | 0 | 0 | 44.50 | 3 | 0.0000179837 | 4.04155e-7 | 4.04155e-7 | dry-run 48, unset 5 | 1 | 0 |
| discovery | 54 | 0 | 0 | 60.50 | 0 | 0 | 0 | 0 | dry-run 44, unset 10 | 54 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 61 | 6.29 |
| actualsValidation | 51 | 1.17 |
| fxDaily | 50 | 2.60 |
| quality | 57 | 45.94 |
| snapshot | 49 | 12.42 |
| validation | 53 | 274.50 |

## other

Coverage: 1344 rows, 2026-11-27T16:56:36.000Z → 2026-12-09T10:35:10.000Z, 11.7 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 44 | 0 | 0 | 65.87 | 13 | 0.000013837 | 2.10078e-7 | 2.10078e-7 | unset 44 | 31 | 8 |
| learn | 203 | 0 | 1 | 258.67 | 20 | 0 | 0 | 0 | unset 203 | 9 | 20 |
| sampler | 254 | 84 | 1 | 537.86 | 222 | 0 | 0 | 0 | unset 254 | 23 | 222 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| data | 2 | 191.69 |
| easy | 357 | 535.50 |
| industry | 46 | 29.09 |
| location | 28 | 18.15 |
| scorer | 369 | 270.80 |
| worldUncertaintyIndex | 41 | 0.17 |

## rocket

Coverage: 2114 rows, 2026-11-27T17:02:08.000Z → 2026-12-09T12:31:56.000Z, 11.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 518 | 0 | 1 | 767.44 | 17 | 0 | 0 | 0 | dry-run 463, fallback-no-table 1, unset 54 | 24 | 17 |
| sampler | 1359 | 102 | 7 | 1737.62 | 1245 | 0 | 0 | 0 | dry-run 1173, fallback-no-table 1, unset 185 | 83 | 1245 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 237 | 278.39 |

## sloth

Coverage: 3433 rows, 2026-11-27T17:03:58.000Z → 2026-12-09T11:45:50.000Z, 11.8 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 101 | 0 | 0 | 58.35 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 76, unset 10 | 22 | 0 |
| Forests | 496 | 0 | 0 | 439.80 | 198 | 0.00324744 | 0.00000738392 | 0.00000738392 | dry-run 58, fallback-ineligible 369, unset 69 | 6 | 11 |
| IntelligentDesign | 104 | 0 | 1 | 222.75 | 28 | 0.0000459409 | 2.06248e-7 | 2.07456e-7 | dry-run 13, fallback-ineligible 81, unset 10 | 75 | 10 |
| Lamarck | 216 | 0 | 0 | 194.48 | 15 | 0.000153761 | 7.90638e-7 | 7.90638e-7 | dry-run 34, fallback-ineligible 153, unset 29 | 7 | 0 |
| Ockham | 112 | 0 | 1 | 97.20 | 25 | 0.000170338 | 0.00000175243 | 0.00000175623 | dry-run 14, fallback-ineligible 83, unset 15 | 1 | 3 |
| discovery | 111 | 0 | 0 | 122.14 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 84, unset 15 | 111 | 0 |
| discoveryReplay | 79 | 0 | 0 | 7.90 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 55, unset 10 | 79 | 0 |
| sampler | 572 | 18 | 4 | 772.02 | 515 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 435, unset 70 | 33 | 515 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 115 | 22.90 |
| exchange | 103 | 26.52 |
| fx | 108 | 39.50 |
| industry | 109 | 69.68 |
| location | 118 | 76.46 |
| team | 330 | 388.98 |
| team-ID | 110 | 75.84 |
| team-backprop | 105 | 17.03 |
| team-discovery | 116 | 44.61 |
| team-forests | 114 | 0.46 |
| team-lamarck | 103 | 80.24 |
| team-ockham | 98 | 0.38 |
| team-terminal | 113 | 7.73 |
