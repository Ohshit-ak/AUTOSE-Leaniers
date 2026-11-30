## runs/2006 - eirene sys 15/qwen-chain-v5-weak2

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 57.00 (57–57) |
| L1 accepted | 55.67 (55–57) |
| L1 chain (two components) | 3.00 (3–3) |
| L1 single (not split) | 49.00 (49–49) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 3.67 (3–5) |
| L2 components implemented | 45.00 (45–45) |
| L2 components total | 58.67 (58–60) |
| end to end | 43.00 (43–43) |
| end to end, chain | 2.00 (2–2) |
| end to end, single | 41.00 (41–41) |
| L1 attempts per split spec | 2.27 (2.00–2.40) |
| minutes | 15.01 (13.99–15.84) |
| weak specs (satisfied by copies and constants) | 20.00 (20–20) |
| end to end, non-trivial or copy-ok spec (headline) | 26.67 (26–27) |
| end to end, verified against a weak spec | 16.33 (16–17) |
| end to end, non-trivial spec | 25.67 (25–26) |
| weak specs that only pass data through (copy-ok) | 2.00 (2–2) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 35.00 (35–35) |
| L2 implemented with the model | 10.00 (10–10) |
| L2 result fields written by the harness | 52.67 (52–53) |
| L2 result fields written by the model | 14.67 (14–15) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 4.67 (4–5) |
| end to end, verified against a weak spec, model wrote code | 5.33 (5–6) |
| end to end, non-trivial spec, model wrote code | 4.67 (4–5) |
| repair loops stopped early (L1 + L2) | 7.67 (6–9) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 43.00 (43–43) |
| specs, requirement | 57.00 (57–57) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| unknown-field | 0.67 (0–1) |
| po2 | 0.67 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 13.00 (12–14) |
| unknown-name | 0.67 (0–1) |

### Specs with exactly one of two components implemented

none

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 3.00 (3–3) |

Not end to end in every repetition (12): 13.5.8/S1, 3.3.4/S1, 3.8.4/S1, 4.5.36/S1, 4.5.9/S1, 5.5.2/S1, 5.6.1/S1, 7.3.3/S1, 8.3.2/S1, 9.2.1/S1, 9.2.6/S1, 9.2.8/S1

## runs/2006 - eirene sys 15/qwen-chain-v5

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 58.00 (58–58) |
| L1 accepted | 54.67 (54–55) |
| L1 chain (two components) | 4.00 (4–4) |
| L1 single (not split) | 47.00 (47–47) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 3.67 (3–4) |
| L2 components implemented | 49.33 (48–50) |
| L2 components total | 58.67 (58–59) |
| end to end | 45.33 (44–46) |
| end to end, chain | 3.67 (3–4) |
| end to end, single | 41.67 (40–43) |
| L1 attempts per split spec | 2.94 (2.57–3.25) |
| minutes | 11.30 (11.01–11.47) |
| weak specs (satisfied by copies and constants) | 25.00 (25–25) |
| end to end, non-trivial or copy-ok spec (headline) | 24.00 (23–25) |
| end to end, verified against a weak spec | 21.33 (21–22) |
| end to end, non-trivial spec | 24.00 (23–25) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 37.33 (37–38) |
| L2 implemented with the model | 12.00 (10–13) |
| L2 result fields written by the harness | 55.67 (55–56) |
| L2 result fields written by the model | 16.33 (13–18) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 7.00 (6–8) |
| end to end, verified against a weak spec, model wrote code | 4.33 (4–5) |
| end to end, non-trivial spec, model wrote code | 7.00 (6–8) |
| repair loops stopped early (L1 + L2) | 4.67 (4–6) |
| L1 chain with a repaired second `pre` | 0.33 (0–1) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 45.33 (44–46) |
| specs, requirement | 58.00 (58–58) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| visibility | 2.00 (2–2) |
| unknown-field | 0.67 (0–1) |
| po2 | 0.67 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 6.67 (6–8) |
| unknown-field | 1.33 (0–2) |
| syntax | 1.00 (0–2) |
| type-error | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep3 | 7.3.3/S1 | second (`ShowMessageContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 4.00 (4–4) |

Not end to end in every repetition (11): 10.5.1/S1, 13.5.8/S1, 3.7.3/S1, 4.5.36/S1, 4.5.9/S1, 5.4.9/S1, 5.6.1/S1, 5.6.3/S1, 8.2.3/S1, 9.2.1/S1, 9.2.6/S1
