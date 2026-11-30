## runs/2007-eirene_fun_7-2/qwen-chain-v5-weak2

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 87.00 (87–87) |
| L1 accepted | 85.00 (84–86) |
| L1 chain (two components) | 1.67 (1–2) |
| L1 single (not split) | 77.00 (77–77) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 6.33 (5–8) |
| L2 components implemented | 69.33 (68–70) |
| L2 components total | 86.67 (86–87) |
| end to end | 68.33 (67–69) |
| end to end, chain | 0.33 (0–1) |
| end to end, single | 68.00 (67–69) |
| L1 attempts per split spec | 3.48 (3.20–3.75) |
| minutes | 21.38 (18.34–23.52) |
| weak specs (satisfied by copies and constants) | 31.00 (31–31) |
| end to end, non-trivial or copy-ok spec (headline) | 39.33 (38–40) |
| end to end, verified against a weak spec | 29.00 (29–29) |
| end to end, non-trivial spec | 39.33 (38–40) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 48.33 (47–50) |
| L2 implemented with the model | 21.00 (20–22) |
| L2 result fields written by the harness | 95.33 (90–100) |
| L2 result fields written by the model | 39.67 (37–42) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 12.33 (12–13) |
| end to end, verified against a weak spec, model wrote code | 8.00 (8–8) |
| end to end, non-trivial spec, model wrote code | 12.33 (12–13) |
| repair loops stopped early (L1 + L2) | 8.00 (6–10) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 68.33 (67–69) |
| specs, requirement | 87.00 (87–87) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 2.00 (1–3) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 14.67 (14–15) |
| type-error | 1.33 (1–2) |
| unknown-field | 0.67 (0–1) |
| proof | 0.33 (0–1) |
| unknown-name | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 4.1.2 | second (`FormatRadiosContract`) | po3 | — |
| rep3 | 4.1.2 | second (`FormatOutputContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 1.67 (1–2) |

Not end to end in every repetition (17): 11.2.1.10, 11.3.3.5, 12.3.1, 12.3.2, 14.2.8, 4.1.2, 5.2.2.30, 5.2.2.7, 5.2.2ii, 5.2.3.25, 5.2.3.25ix, 5.2.3.25x, 5.2.3.26, 5.2.3.36, 5.2.3.37, 7.2.2.3, 9.2.1.2

## runs/2007-eirene_fun_7-2/qwen-chain-v5

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 92.00 (92–92) |
| L1 accepted | 91.33 (90–92) |
| L1 chain (two components) | 2.33 (1–3) |
| L1 single (not split) | 75.00 (75–75) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 14.00 (12–16) |
| L2 components implemented | 72.00 (71–74) |
| L2 components total | 93.67 (93–95) |
| end to end | 70.00 (68–72) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 70.00 (68–72) |
| L1 attempts per split spec | 2.64 (2.00–3.60) |
| minutes | 24.66 (24.34–25.03) |
| weak specs (satisfied by copies and constants) | 31.00 (31–31) |
| end to end, non-trivial or copy-ok spec (headline) | 41.00 (39–43) |
| end to end, verified against a weak spec | 29.00 (29–29) |
| end to end, non-trivial spec | 41.00 (39–43) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 42.67 (42–43) |
| L2 implemented with the model | 29.33 (28–31) |
| L2 result fields written by the harness | 88.67 (85–92) |
| L2 result fields written by the model | 46.67 (46–48) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 17.00 (15–19) |
| end to end, verified against a weak spec, model wrote code | 12.00 (12–12) |
| end to end, non-trivial spec, model wrote code | 17.00 (15–19) |
| repair loops stopped early (L1 + L2) | 10.33 (9–11) |
| L1 chain with a repaired second `pre` | 0.33 (0–1) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 70.00 (68–72) |
| specs, requirement | 92.00 (92–92) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| unknown-field | 0.33 (0–1) |
| po2 | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 20.33 (19–21) |
| unknown-field | 1.00 (1–1) |
| type-error | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 5.2.3.32 | second (`FinalizeContract`) | po3 | — |
| rep2 | 3.5.1 | first (`ComputeParticipantsContract`) | po3 | — |
| rep2 | 5.2.3.32 | second (`FinalizeContract`) | po3 | — |
| rep3 | 3.5.1 | first (`ComputeParticipantsContract`) | po3 | — |
| rep3 | 4.1.2 | second (`FormatOutputContract`) | po3 | — |
| rep3 | 5.2.3.32 | second (`FinalizeContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 2.33 (1–3) |

Not end to end in every repetition (19): 10.2.1, 12.2.1, 12.2.3, 13.1.6, 14.2.8, 2.3.12, 3.5.1, 5.2.2.37, 5.2.2.60, 5.2.2.61, 5.2.3.25ix, 5.2.3.26, 5.2.3.32, 5.2.3.40, 5.2.3.9, 5.2.4.4, 7.2.2.2, 7.2.2.3, 7.2.3.9i
