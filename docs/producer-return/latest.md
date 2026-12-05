# Producer return (producer-return-v1)

Generated: 2026-12-05T09:53:36.000Z | GRQ version: 1.2.124 | Window: 28 days | Half-life: 7 days

Coverage: 4999 rows, 2026-11-27T16:56:36.000Z → 2026-12-05T09:21:03.000Z, 7.7 days, hosts: GRQ-10, GRQ-11, GRQ-12, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2

Current corpus: dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-11-27T17:02:08.000Z | 2026-12-05T07:02:10.000Z | 2848 | 0.12 | 0.988281 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 4 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 6 |
| Lamarck | 2 | 20 | 7 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 59 |
| Ockham | 1 | 10 | 9 |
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
| Forests | 4 | 40 | 87 |
| Ockham | 1 | 10 | 26 |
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

Follow: not eligible: 7.4 days of ledger coverage (minimum 14); 2 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: not eligible: 7.6 days of ledger coverage (minimum 14); 2 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: not eligible: 7.7 days of ledger coverage (minimum 14); 2 dated history files with derived weights (minimum 7)

Verdict: pending (computed) — no sloth ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

## elephant

Coverage: 512 rows, 2026-11-27T17:45:00.000Z → 2026-12-05T03:06:08.000Z, 7.4 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 41 | 0 | 0 | 24.42 | 0 | 0 | 0 | 0 | dry-run 38, unset 3 | 12 | 0 |
| Forests | 97 | 0 | 1 | 85.61 | 41 | 0.000767344 | 0.00000896313 | 0.00000899185 | dry-run 85, unset 12 | 2 | 2 |
| IntelligentDesign | 26 | 0 | 0 | 61.13 | 15 | 0.0000160237 | 2.6212e-7 | 2.6212e-7 | dry-run 21, unset 5 | 11 | 11 |
| Lamarck | 75 | 0 | 0 | 63.20 | 11 | 0.0000236784 | 3.74655e-7 | 3.74655e-7 | dry-run 64, unset 11 | 2 | 1 |
| Ockham | 28 | 0 | 0 | 23.63 | 3 | 0.0000179837 | 7.60963e-7 | 7.60963e-7 | dry-run 23, unset 5 | 1 | 0 |
| discovery | 40 | 0 | 0 | 45.16 | 0 | 0 | 0 | 0 | dry-run 30, unset 10 | 40 | 0 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| ATO | 40 | 4.82 |
| actualsValidation | 35 | 0.68 |
| fxDaily | 29 | 1.57 |
| quality | 39 | 37.34 |
| snapshot | 29 | 6.67 |
| validation | 33 | 169.33 |

## other

Coverage: 907 rows, 2026-11-27T16:56:36.000Z → 2026-12-05T08:30:24.000Z, 7.6 days, hosts: GRQ-11, GRQ-12, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 33 | 0 | 0 | 48.86 | 12 | 0.000013837 | 2.83205e-7 | 2.83205e-7 | unset 33 | 21 | 7 |
| learn | 128 | 0 | 1 | 170.52 | 16 | 0 | 0 | 0 | unset 128 | 9 | 16 |
| sampler | 192 | 50 | 0 | 379.04 | 166 | 0 | 0 | 0 | unset 192 | 20 | 166 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| easy | 225 | 337.60 |
| industry | 33 | 20.67 |
| location | 23 | 14.86 |
| scorer | 241 | 179.84 |
| worldUncertaintyIndex | 32 | 0.13 |

## rocket

Coverage: 1387 rows, 2026-11-27T17:02:08.000Z → 2026-12-05T06:59:07.000Z, 7.6 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 328 | 0 | 1 | 488.66 | 15 | 0 | 0 | 0 | dry-run 274, unset 54 | 24 | 15 |
| sampler | 906 | 33 | 6 | 1125.28 | 798 | 0 | 0 | 0 | dry-run 720, fallback-no-table 1, unset 185 | 83 | 798 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| team | 153 | 179.36 |

## sloth

Coverage: 2193 rows, 2026-11-27T17:03:58.000Z → 2026-12-05T09:21:03.000Z, 7.7 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 62 | 0 | 0 | 37.03 | 0 | 0 | 0 | 0 | dry-run 15, fallback-ineligible 37, unset 10 | 15 | 0 |
| Forests | 310 | 0 | 0 | 286.50 | 185 | 0.0031248 | 0.0000109069 | 0.0000109069 | dry-run 58, fallback-ineligible 183, unset 69 | 6 | 11 |
| IntelligentDesign | 68 | 0 | 1 | 151.39 | 27 | 0.0000459409 | 3.03463e-7 | 3.05224e-7 | dry-run 13, fallback-ineligible 45, unset 10 | 40 | 9 |
| Lamarck | 143 | 0 | 0 | 133.22 | 13 | 0.000150141 | 0.00000112702 | 0.00000112702 | dry-run 34, fallback-ineligible 80, unset 29 | 7 | 0 |
| Ockham | 68 | 0 | 1 | 60.38 | 23 | 0.000163447 | 0.00000270713 | 0.0000027093 | dry-run 14, fallback-ineligible 39, unset 15 | 1 | 3 |
| discovery | 80 | 0 | 0 | 87.97 | 0 | 0 | 0 | 0 | dry-run 12, fallback-ineligible 53, unset 15 | 80 | 0 |
| discoveryReplay | 71 | 0 | 0 | 7.12 | 0 | 0 | 0 | 0 | dry-run 14, fallback-ineligible 47, unset 10 | 71 | 0 |
| sampler | 357 | 3 | 3 | 462.70 | 305 | 0 | 0 | 0 | dry-run 67, fallback-ineligible 220, unset 70 | 32 | 305 |

Fixed options:

| Option | Runs | Host-hours |
| --- | --- | --- |
| IntelligentDesignFX | 65 | 12.89 |
| exchange | 72 | 18.70 |
| fx | 69 | 25.33 |
| industry | 66 | 42.54 |
| location | 74 | 47.92 |
| team | 216 | 254.55 |
| team-ID | 64 | 42.03 |
| team-backprop | 62 | 10.13 |
| team-discovery | 78 | 29.92 |
| team-forests | 68 | 0.27 |
| team-lamarck | 67 | 51.94 |
| team-ockham | 60 | 0.23 |
| team-terminal | 73 | 5.02 |
