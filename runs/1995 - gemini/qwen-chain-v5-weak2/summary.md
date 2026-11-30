## runs/1995 - gemini/qwen-chain-v5-weak2

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 39.00 (39–39) |
| L1 accepted | 38.67 (38–39) |
| L1 chain (two components) | 2.67 (2–3) |
| L1 single (not split) | 35.00 (35–35) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 1.00 (1–1) |
| L2 components implemented | 34.67 (33–36) |
| L2 components total | 41.33 (40–42) |
| end to end | 32.00 (31–33) |
| end to end, chain | 2.67 (2–3) |
| end to end, single | 29.33 (29–30) |
| L1 attempts per split spec | 1.67 (1–2) |
| minutes | 7.28 (6.69–8.01) |
| weak specs (satisfied by copies and constants) | 12.00 (12–12) |
| end to end, non-trivial or copy-ok spec (headline) | 22.00 (22–22) |
| end to end, verified against a weak spec | 10.00 (9–11) |
| end to end, non-trivial spec | 22.00 (22–22) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 24.33 (24–25) |
| L2 implemented with the model | 10.33 (9–11) |
| L2 result fields written by the harness | 46.67 (45–48) |
| L2 result fields written by the model | 11.67 (9–14) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 6.00 (6–6) |
| end to end, verified against a weak spec, model wrote code | 4.00 (3–5) |
| end to end, non-trivial spec, model wrote code | 6.00 (6–6) |
| repair loops stopped early (L1 + L2) | 2.33 (1–4) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 32.00 (31–33) |
| specs, requirement | 39.00 (39–39) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 5.67 (5–6) |
| syntax | 1.00 (1–1) |

### Specs with exactly one of two components implemented

none

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 2.67 (2–3) |

Not end to end in every repetition (6): 2.14.3/I4, 3.2.3/S1, 3.2.5/S3, 3.2.5/S6, 3.3.1/S6, 4.2.2.1/S3

## runs/1995 - gemini/qwen-chain-v5

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 37.00 (37–37) |
| L1 accepted | 35.00 (34–36) |
| L1 chain (two components) | 1.67 (1–2) |
| L1 single (not split) | 30.00 (30–30) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 3.33 (3–4) |
| L2 components implemented | 29.00 (27–30) |
| L2 components total | 36.67 (35–38) |
| end to end | 27.33 (26–28) |
| end to end, chain | 1.33 (1–2) |
| end to end, single | 26.00 (25–27) |
| L1 attempts per split spec | 2.78 (2.33–3.25) |
| minutes | 10.15 (9.60–11.12) |
| weak specs (satisfied by copies and constants) | 19.00 (19–19) |
| end to end, non-trivial or copy-ok spec (headline) | 10.67 (10–11) |
| end to end, verified against a weak spec | 16.67 (16–17) |
| end to end, non-trivial spec | 10.67 (10–11) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 20.33 (20–21) |
| L2 implemented with the model | 8.67 (7–10) |
| L2 result fields written by the harness | 42.67 (42–43) |
| L2 result fields written by the model | 17.00 (14–19) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 0.67 (0–1) |
| end to end, verified against a weak spec, model wrote code | 7.67 (7–8) |
| end to end, non-trivial spec, model wrote code | 0.67 (0–1) |
| repair loops stopped early (L1 + L2) | 4.00 (3–5) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 27.33 (26–28) |
| specs, requirement | 37.00 (37–37) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 1.67 (1–2) |
| type-error | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 7.33 (7–8) |
| type-error | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | 4.2.4.2/I3 | second (`FinalizeContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 1.67 (1–2) |

Not end to end in every repetition (8): 2.10/S4, 2.7.1/S6, 3.2.3/S1, 3.2.5/S6, 3.3.1/S6, 4.2.2.1/S3, 4.2.4.2/I3, 4.3.1.2.1/I4
