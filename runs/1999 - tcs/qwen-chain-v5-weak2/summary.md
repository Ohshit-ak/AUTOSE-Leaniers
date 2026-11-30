## runs/1999 - tcs/qwen-chain-v5-weak2

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 46.00 (46–46) |
| L1 accepted | 43.67 (41–45) |
| L1 chain (two components) | 3.00 (1–5) |
| L1 single (not split) | 35.00 (35–35) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 5.67 (5–7) |
| L2 components implemented | 39.33 (34–45) |
| L2 components total | 46.67 (42–50) |
| end to end | 36.33 (33–40) |
| end to end, chain | 2.00 (0–4) |
| end to end, single | 34.33 (33–36) |
| L1 attempts per split spec | 3.25 (2.75–4.00) |
| minutes | 14.58 (14.23–15.25) |
| weak specs (satisfied by copies and constants) | 11.00 (11–11) |
| end to end, non-trivial or copy-ok spec (headline) | 25.67 (23–29) |
| end to end, verified against a weak spec | 10.67 (10–11) |
| end to end, non-trivial spec | 25.67 (23–29) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 20.33 (19–22) |
| L2 implemented with the model | 19.00 (15–23) |
| L2 result fields written by the harness | 95.67 (86–103) |
| L2 result fields written by the model | 40.67 (33–49) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 13.33 (11–16) |
| end to end, verified against a weak spec, model wrote code | 3.67 (3–4) |
| end to end, non-trivial spec, model wrote code | 13.33 (11–16) |
| repair loops stopped early (L1 + L2) | 5.67 (3–8) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 36.33 (33–40) |
| specs, requirement | 46.00 (46–46) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| visibility | 1.00 (1–1) |
| po2 | 0.67 (0–2) |
| type-error | 0.67 (0–2) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 6.00 (5–7) |
| syntax | 0.67 (0–1) |
| unknown-name | 0.67 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 3.2.1.1.1/S2 | second (`GenerateIconsContract`) | po3 | — |
| rep2 | 3.2.1.1.1/S2 | second (`ProcessIconsContract`) | po3 | — |
| rep3 | 3.2.1.1.1/S2 | second (`ProcessIconsContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 3.00 (1–5) |

Not end to end in every repetition (6): 3.13.1/S4, 3.2.1.1.1/S2, 3.2.2.2.1/S1, 3.2.5.2/S1, 3.3.1.6/S2, 3.8.1/S1

## runs/1999 - tcs/qwen-chain-v5

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 46.00 (46–46) |
| L1 accepted | 42.67 (42–43) |
| L1 chain (two components) | 0.67 (0–1) |
| L1 single (not split) | 37.00 (37–37) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 5.00 (4–6) |
| L2 components implemented | 34.67 (33–36) |
| L2 components total | 43.33 (43–44) |
| end to end | 34.00 (32–35) |
| end to end, chain | 0.33 (0–1) |
| end to end, single | 33.67 (32–35) |
| L1 attempts per split spec | 4.17 (3.50–5.00) |
| minutes | 15.97 (14.68–16.67) |
| weak specs (satisfied by copies and constants) | 15.00 (15–15) |
| end to end, non-trivial or copy-ok spec (headline) | 19.00 (17–20) |
| end to end, verified against a weak spec | 15.00 (15–15) |
| end to end, non-trivial spec | 19.00 (17–20) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 19.67 (19–20) |
| L2 implemented with the model | 15.00 (13–16) |
| L2 result fields written by the harness | 83.00 (81–85) |
| L2 result fields written by the model | 41.33 (37–44) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 8.00 (6–9) |
| end to end, verified against a weak spec, model wrote code | 7.00 (7–7) |
| end to end, non-trivial spec, model wrote code | 8.00 (6–9) |
| repair loops stopped early (L1 + L2) | 5.33 (4–6) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) (in 2 of 3 repetitions) |
| end to end, requirement | 34.00 (32–35) |
| specs, requirement | 46.00 (46–46) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 2.67 (2–4) |
| syntax | 0.67 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 8.00 (7–10) |
| unknown-name | 0.67 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 3.2.1/S6 | second (`GenerateOutputContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 0.67 (0–1) |

Not end to end in every repetition (10): 3.1.1/S2, 3.11.3/S1, 3.14/S3, 3.2.2.1/S1, 3.2.2.2.1/S1, 3.2.2.2/S1, 3.2.3.1/S4, 3.2.3.2/S1, 3.3.1.6/S2, 3.8.1/S1
