## runs/2005 - phin/qwen-chain-v5-weak2

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 36.00 (36–36) |
| L1 accepted | 35.67 (35–36) |
| L1 chain (two components) | 1.00 (1–1) |
| L1 single (not split) | 34.00 (34–34) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 0.67 (0–1) |
| L2 components implemented | 25.67 (25–26) |
| L2 components total | 36.67 (36–37) |
| end to end | 24.67 (24–25) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 24.67 (24–25) |
| L1 attempts per split spec | 1.67 (1–3) |
| minutes | 10.63 (9.49–11.51) |
| weak specs (satisfied by copies and constants) | 12.00 (12–12) |
| end to end, non-trivial or copy-ok spec (headline) | 14.67 (14–15) |
| end to end, verified against a weak spec | 10.00 (10–10) |
| end to end, non-trivial spec | 13.67 (13–14) |
| weak specs that only pass data through (copy-ok) | 2.00 (2–2) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 21.67 (21–22) |
| L2 implemented with the model | 4.00 (4–4) |
| L2 result fields written by the harness | 75.00 (69–78) |
| L2 result fields written by the model | 5.00 (5–5) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 2.00 (2–2) |
| end to end, verified against a weak spec, model wrote code | 2.00 (2–2) |
| end to end, non-trivial spec, model wrote code | 2.00 (2–2) |
| repair loops stopped early (L1 + L2) | 1.00 (0–2) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 24.67 (24–25) |
| specs, requirement | 36.00 (36–36) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| visibility | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 9.00 (9–9) |
| type-error | 1.00 (1–1) |
| unknown-field | 0.67 (0–1) |
| syntax | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 2.4.1/S1 | second (`ShowResultsContract`) | po3 | — |
| rep2 | 2.4.1/S1 | second (`ShowResultsContract`) | po3 | — |
| rep3 | 2.4.1/S1 | second (`ShowResultsContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 1.00 (1–1) |

Not end to end in every repetition (11): 2.2.4.2b/S1, 2.2.6.1/S1, 2.2.6.2/S1, 2.2.6.6/S1, 2.2.6.9/S1, 2.3.1.1/S1, 2.3.3.3/S1, 2.4.1/S1, 2.5.10/S1, 2.5.3/S1, 2.5.7/S1

## runs/2005 - phin/qwen-chain-v5

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 34.00 (34–34) |
| L1 accepted | 33.33 (33–34) |
| L1 chain (two components) | 1.33 (1–2) |
| L1 single (not split) | 31.00 (31–31) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 1.00 (1–1) |
| L2 components implemented | 26.00 (25–27) |
| L2 components total | 34.67 (34–36) |
| end to end | 24.67 (24–25) |
| end to end, chain | 0.67 (0–1) |
| end to end, single | 24.00 (24–24) |
| L1 attempts per split spec | 2.83 (2.50–3.50) |
| minutes | 7.06 (6.66–7.41) |
| weak specs (satisfied by copies and constants) | 11.00 (11–11) |
| end to end, non-trivial or copy-ok spec (headline) | 15.67 (15–16) |
| end to end, verified against a weak spec | 9.00 (9–9) |
| end to end, non-trivial spec | 13.67 (13–14) |
| weak specs that only pass data through (copy-ok) | 2.00 (2–2) |
| end to end, copy-ok spec | 2.00 (2–2) |
| L2 implemented by the harness skeleton alone | 21.33 (21–22) |
| L2 implemented with the model | 4.67 (4–5) |
| L2 result fields written by the harness | 66.67 (66–68) |
| L2 result fields written by the model | 9.00 (8–10) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 2.67 (2–3) |
| end to end, verified against a weak spec, model wrote code | 1.00 (1–1) |
| end to end, non-trivial spec, model wrote code | 1.67 (1–2) |
| repair loops stopped early (L1 + L2) | 3.33 (3–4) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 24.67 (24–25) |
| specs, requirement | 34.00 (34–34) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 0.67 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 6.33 (5–7) |
| syntax | 2.33 (2–3) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | 2.5.3/S1 | first (`ComputeMessageIDContract`) | po3 | — |
| rep3 | 2.5.3/S1 | first (`ComputeMessageIDContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 1.33 (1–2) |

Not end to end in every repetition (8): 1/S5, 2.2.6.1/S1, 2.2.6.2/S1, 2.2.6.6/S1, 2.3.1.1/S1, 2.3.3.3/S1, 2.5.7/S1, 2.5.9/S1
