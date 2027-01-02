# Producer return (producer-return-v1)

Generated: 2027-01-02T13:52:47.000Z | GRQ version: 1.2.346 | Window: 28 days | Half-life: 7 days

Coverage: 19981 rows, 2026-12-05T13:59:53.000Z → 2027-01-02T12:38:42.000Z, 27.9 days, hosts: GRQ-10, GRQ-11, GRQ-13, GRQ-16, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

Current corpus: 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056

Hand pools: elephant (ATO 1, Backprop 1, Forests 3, IntelligentDesign 1, Lamarck 2, Ockham 1, actualsValidation 1, discovery 1, fxDaily 1, learn 0, quality 1, snapshot 1, team 0, team-backprop 0, team-forests 0, team-lamarck 0, team-ockham 0, validation 1); rocket (learn 2, sampler 5); sloth (Backprop 1, Forests 4, IntelligentDesign 1, IntelligentDesignFX 1, Lamarck 2, Ockham 1, discovery 1, discoveryReplay 1, exchange 1, fx 1, industry 1, location 1, sampler 5, team 1, team-ID 1, team-backprop 1, team-discovery 1, team-forests 1, team-lamarck 1, team-ockham 1, team-terminal 1)

## Corpus segments

| Data sha | First row | Last row | Rows | Age (days) | Weight |
| --- | --- | --- | --- | --- | --- |
| dc5cbe3badcdbd1a6518bbbed2925ac88848be40dae34ae19a200ec4a9e03fc7 | 2026-12-05T14:02:25.000Z | 2026-12-13T14:17:31.000Z | 3013 | 19.98 | 0.138246 |
| 643f0891db5c7da80635923f603b85b6dd6bdc5b18f7cba22b686a73e74d8f97 | 2026-12-13T14:25:28.000Z | 2026-12-25T01:35:56.000Z | 4973 | 8.51 | 0.430487 |
| 81c564b2b08f5e48ce61c079c223b8e35b705cd73241d47957a417789762d760 | 2026-12-25T00:12:12.000Z | 2026-12-25T20:37:58.000Z | 377 | 7.72 | 0.465657 |
| 40204c1185477f77634e7bb98b9ede2be67287ea5b2c31c179d662ab0e4d1056 | 2026-12-25T19:53:44.000Z | 2027-01-02T12:38:42.000Z | 3628 | 0.05 | 0.994919 |

## Pool weights

### elephant

Derived: derived from decayed return: 6 competing producers share 90 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| discovery | 1 | 10 | 5 |
| team | 0 | 0 | 0 |
| learn | 0 | 0 | 0 |
| IntelligentDesign | 1 | 10 | 8 |
| Lamarck | 2 | 20 | 11 |
| Backprop | 1 | 10 | 5 |
| Forests | 3 | 30 | 44 |
| Ockham | 1 | 10 | 17 |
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

Derived: unknown return: learn published but no publish has a measured gain

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| learn | 2 | 20 | 20 |
| sampler | 5 | 50 | 50 |

### sloth

Derived: derived from decayed return: 8 competing producers share 160 at scale 10 with a 30% floor

| Option | Hand | Hand at scale 10 | Derived |
| --- | --- | --- | --- |
| sampler | 5 | 50 | 10 |
| discovery | 1 | 10 | 8 |
| team | 1 | 10 | 10 |
| team-ID | 1 | 10 | 10 |
| team-discovery | 1 | 10 | 10 |
| team-terminal | 1 | 10 | 10 |
| team-lamarck | 1 | 10 | 10 |
| team-backprop | 1 | 10 | 10 |
| team-forests | 1 | 10 | 10 |
| team-ockham | 1 | 10 | 10 |
| IntelligentDesign | 1 | 10 | 9 |
| Lamarck | 2 | 20 | 15 |
| Backprop | 1 | 10 | 7 |
| Forests | 4 | 40 | 65 |
| Ockham | 1 | 10 | 17 |
| industry | 1 | 10 | 10 |
| location | 1 | 10 | 10 |
| exchange | 1 | 10 | 10 |
| fx | 1 | 10 | 10 |
| discoveryReplay | 1 | 10 | 29 |
| IntelligentDesignFX | 1 | 10 | 10 |

## Follow eligibility and verdict

Predeclared rule: the switch day is the UTC day of the class's first ledger row with pool_mode=follow. Compare the 14 UTC days before it with the 14 days from it. Metric: fleet gain (rows with adopted=cluster and basis=same; re-baseline rows are not gains) divided by fleet producer host-hours. pending: no switch yet, or the after-window is incomplete. pass: after not lower than before. negative: after lower. inconclusive: either window has under 10 days of ledger coverage or zero host-hours, or under 50% of the class's producer runs in the after-window ran in follow.

Eligibility rule: at least 14 days of ledger coverage, at least 7 dated history files with derived weights, verdict pending or pass.

A final verdict is written once to `verdict-<class>.json` beside `latest.json` and is never overwritten. Removing that file does not start a new trial: the ledger still holds the first trial's follow rows, so the same verdict is computed again. To try again, an operator replaces the file with a reset marker (schema `producer-return-trial-reset-v1`, with `class` and an ISO `resetAfter`); the switch row is then the class's first pool_mode=follow row after `resetAfter`, and the next final verdict replaces the marker.

### elephant

Follow: eligible: 27.833159722222224 days of ledger coverage, 30 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no elephant ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### rocket

Follow: eligible: 27.941863425925927 days of ledger coverage, 18 dated history files with derived weights, verdict pending

Verdict: pending (computed) — no rocket ledger row has pool_mode=follow yet

Switch: n/a

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | n/a | n/a | n/a | n/a | n/a | n/a |
| After | n/a | n/a | n/a | n/a | n/a | n/a |

Follow share in the after-window: 0 of 0 producer runs (n/a)

### sloth

Follow: eligible: 27.893946759259258 days of ledger coverage, 30 dated history files with derived weights, verdict pass

Verdict: pass (recorded in verdict-sloth.json) — after gain per host-hour 0 is not lower than before 0

Switch: 2026-12-11T23:10:08.000Z

| Window | Start | End | Days covered | Fleet gain | Fleet host-hours | Gain per host-hour |
| --- | --- | --- | --- | --- | --- | --- |
| Before | 2026-11-27T00:00:00.000Z | 2026-12-11T00:00:00.000Z | 14 | 0 | 6523.41 | 0 |
| After | 2026-12-11T00:00:00.000Z | 2026-12-25T00:00:00.000Z | 14 | 0 | 6604.85 | 0 |

Follow share in the after-window: 2265 of 2404 producer runs (94.2%)

## elephant

Coverage: 1726 rows, 2026-12-05T14:18:41.000Z → 2027-01-02T10:18:26.000Z, 27.8 days, hosts: GRQ-25, GRQ-3, Mac-Ultra-M2

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 135 | 0 | 0 | 84.75 | 0 | 0 | 0 | 0 | 86 | 0 | 0 | 0 | dry-run 135 | 49 | 0 |
| Forests | 347 | 11 | 0 | 312.35 | 142 | 134 | 0 | 0 | 194 | 0.00357742 | 0.0000178921 | 0.0000147354 | dry-run 347 | 0 | 8 |
| IntelligentDesign | 122 | 0 | 1 | 270.96 | 73 | 22 | 0 | 0 | 0 | 0.000341326 | 0.00000293678 | 0.00000133574 | dry-run 122 | 48 | 51 |
| Lamarck | 216 | 0 | 0 | 187.87 | 30 | 30 | 0 | 0 | 186 | 0.000296506 | 0.00000381747 | 0.00000239778 | dry-run 216 | 0 | 0 |
| Ockham | 105 | 0 | 1 | 88.12 | 30 | 29 | 0 | 0 | 74 | 0.000217018 | 0.00000781769 | 0.00000458209 | dry-run 105 | 0 | 1 |
| discovery | 112 | 1 | 0 | 98.13 | 12 | 10 | 6 | 53 | 0 | 0.000024955 | 1.92414e-7 | 2.80946e-7 | dry-run 112 | 40 | 2 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| ATO | 105 | 57 | 0 | 17.06 |  |
| actualsValidation | 101 | 12 | 0 | 8.93 |  |
| fxDaily | 133 | 0 | 0 | 7.14 |  |
| quality | 98 | 31 | 0 | 111.54 | none 23 |
| snapshot | 125 | 1 | 0 | 50.16 | no-candidate 7, none 51, samples 6, skipped 60 |
| validation | 127 | 0 | 1 | 733.15 |  |

## other

Coverage: 3385 rows, 2026-12-05T14:11:42.000Z → 2027-01-02T12:06:14.000Z, 27.9 days, hosts: GRQ-11, GRQ-16, GRQ-3, GRQ-7, Mac-Ultra-M2, Tinas-MacBook-Air

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| IntelligentDesign | 53 | 1 | 0 | 84.49 | 17 | 5 | 0 | 0 | 0 | 0.0000376649 | 0.00000196683 | 9.55066e-7 | unset 53 | 35 | 12 |
| learn | 486 | 5 | 0 | 627.06 | 48 | 0 | 0 | 0 | 432 | 0 | 0 | 0 | unset 486 | 0 | 48 |
| sampler | 859 | 242 | 1 | 1342.71 | 606 | 338 | 0 | 0 | 11 | 0.00134628 | 0.0000025912 | 0.00000169057 | unset 859 | 33 | 268 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| data | 12 | 4 | 1 | 658.21 |  |
| easy | 912 | 53 | 0 | 1268.87 |  |
| industry | 66 | 11 | 0 | 35.62 |  |
| location | 59 | 13 | 0 | 29.92 |  |
| scorer | 879 | 387 | 1 | 654.91 |  |
| worldUncertaintyIndex | 59 | 0 | 0 | 0.46 |  |

## rocket

Coverage: 5343 rows, 2026-12-05T14:02:25.000Z → 2027-01-02T12:38:42.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| learn | 1392 | 43 | 3 | 1834.53 | 77 | 0 | 0 | 0 | 1261 | 0 | 0 | 0 | dry-run 1391, fallback-no-table 1 | 6 | 77 |
| sampler | 3355 | 134 | 10 | 4132.11 | 3254 | 1163 | 0 | 0 | 26 | 0.00456906 | 0.0000037826 | 0.00000212766 | dry-run 3354, fallback-no-table 1 | 4 | 2091 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| team | 596 | 58 | 1 | 657.25 | none 6, samples 531 |

## sloth

Coverage: 9527 rows, 2026-12-05T13:59:53.000Z → 2027-01-02T11:27:10.000Z, 27.9 days, hosts: GRQ-10, GRQ-13, GRQ-18, GRQ-19, GRQ-21, GRQ-22, GRQ-24, GRQ-25, GRQ-26, GRQ-3

| Producer | Runs | Failed | Unfinished | Host-hours | Published | Paired | No candidate | Skipped | Candidate not adopted | Gain | Return/h (current corpus) | Return/h (decayed) | Pool modes | Unreported | Basis not same |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Backprop | 218 | 2 | 0 | 117.05 | 2 | 2 | 0 | 0 | 179 | 0.0000320226 | 8.92746e-7 | 5.2774e-7 | fallback-ineligible 58, follow 160 | 35 | 0 |
| Forests | 2365 | 189 | 5 | 1928.49 | 1013 | 961 | 0 | 0 | 1165 | 0.0338297 | 0.000025528 | 0.0000214635 | fallback-ineligible 268, follow 2097 | 0 | 52 |
| IntelligentDesign | 271 | 2 | 0 | 525.83 | 115 | 56 | 0 | 0 | 0 | 0.000319955 | 0.00000215517 | 0.00000115158 | fallback-ineligible 64, fallback-no-table 1, follow 206 | 154 | 59 |
| Lamarck | 408 | 1 | 0 | 342.57 | 65 | 64 | 0 | 0 | 342 | 0.000618021 | 0.00000513637 | 0.00000315626 | fallback-ineligible 101, follow 307 | 0 | 1 |
| Ockham | 454 | 0 | 1 | 381.27 | 153 | 142 | 0 | 0 | 300 | 0.000949729 | 0.00000723227 | 0.00000417359 | fallback-ineligible 60, follow 394 | 0 | 11 |
| discovery | 229 | 2 | 0 | 199.86 | 29 | 27 | 21 | 91 | 0 | 0.0000900036 | 9.79322e-7 | 7.64219e-7 | fallback-ineligible 55, follow 174 | 86 | 2 |
| discoveryReplay | 454 | 15 | 0 | 60.37 | 78 | 67 | 340 | 15 | 1 | 0.00061262 | 0.0000058202 | 0.00000823868 | fallback-ineligible 6, follow 448 | 6 | 11 |
| sampler | 481 | 19 | 1 | 652.79 | 466 | 86 | 0 | 0 | 8 | 0.000333253 | 0.00000317992 | 0.00000156083 | fallback-ineligible 318, follow 163 | 2 | 380 |

Fixed options:

| Option | Runs | Failed | Unfinished | Host-hours | Green outcomes |
| --- | --- | --- | --- | --- | --- |
| IntelligentDesignFX | 351 | 0 | 2 | 73.99 |  |
| exchange | 295 | 0 | 0 | 112.84 |  |
| fx | 297 | 2 | 0 | 92.28 |  |
| industry | 327 | 2 | 0 | 209.25 |  |
| location | 337 | 8 | 1 | 215.93 |  |
| team | 906 | 58 | 2 | 1008.07 | none 19, samples 806 |
| team-ID | 290 | 4 | 0 | 204.91 |  |
| team-backprop | 324 | 0 | 0 | 62.46 |  |
| team-discovery | 294 | 2 | 1 | 121.79 | island 3, no-candidate 7, none 253 |
| team-forests | 303 | 0 | 0 | 1.37 |  |
| team-lamarck | 291 | 9 | 1 | 232.81 |  |
| team-ockham | 316 | 1 | 0 | 1.43 |  |
| team-terminal | 316 | 2 | 0 | 22.34 | samples 265 |
