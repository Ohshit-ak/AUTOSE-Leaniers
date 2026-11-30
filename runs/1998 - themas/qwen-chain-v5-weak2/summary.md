## runs/1998 - themas/qwen-chain-v5-weak2

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 17.00 (17–17) |
| L1 accepted | 15.33 (15–16) |
| L1 chain (two components) | 0.33 (0–1) |
| L1 single (not split) | 12.00 (12–12) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 3.00 (3–3) |
| L2 components implemented | 10.67 (10–12) |
| L2 components total | 15.67 (15–17) |
| end to end | 10.33 (10–11) |
| end to end, chain | 0.33 (0–1) |
| end to end, single | 10.00 (10–10) |
| L1 attempts per split spec | 4.83 (4.50–5.00) |
| minutes | 7.37 (7.36–7.38) |
| weak specs (satisfied by copies and constants) | 6.00 (6–6) |
| end to end, non-trivial or copy-ok spec (headline) | 5.00 (5–5) |
| end to end, verified against a weak spec | 5.33 (5–6) |
| end to end, non-trivial spec | 5.00 (5–5) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 4.67 (4–6) |
| L2 implemented with the model | 6.00 (6–6) |
| L2 result fields written by the harness | 10.67 (9–14) |
| L2 result fields written by the model | 8.00 (8–8) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 2.00 (2–2) |
| end to end, verified against a weak spec, model wrote code | 4.00 (4–4) |
| end to end, non-trivial spec, model wrote code | 2.00 (2–2) |
| repair loops stopped early (L1 + L2) | 1.33 (0–2) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (in 1 of 3 repetitions) |
| end to end, requirement | 10.33 (10–11) |
| specs, requirement | 17.00 (17–17) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 1.67 (1–2) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 4.00 (4–4) |
| syntax | 1.00 (1–1) |

### Specs with exactly one of two components implemented

none

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 0.33 (0–1) |

Not end to end in every repetition (6): 3.1.1.1.3/S1, 3.1.1.3.1/S1, 3.1.10.3/S3, 3.1.5.1.3/S3, 3.1.5.1.3/S4, 3.1.5.3.3/S2

## runs/1998 - themas/qwen-chain-v5

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 18.00 (18–18) |
| L1 accepted | 18.00 (18–18) |
| L1 chain (two components) | 0.00 (0–0) |
| L1 single (not split) | 18.00 (18–18) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 0.00 (0–0) |
| L2 components implemented | 16.00 (16–16) |
| L2 components total | 18.00 (18–18) |
| end to end | 16.00 (16–16) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 16.00 (16–16) |
| L1 attempts per split spec | 0.00 (0.00–0.00) |
| minutes | 3.11 (2.35–4.29) |
| weak specs (satisfied by copies and constants) | 13.00 (13–13) |
| end to end, non-trivial or copy-ok spec (headline) | 4.00 (4–4) |
| end to end, verified against a weak spec | 12.00 (12–12) |
| end to end, non-trivial spec | 4.00 (4–4) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 15.00 (15–15) |
| L2 implemented with the model | 1.00 (1–1) |
| L2 result fields written by the harness | 23.00 (23–23) |
| L2 result fields written by the model | 1.00 (1–1) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 0.00 (0–0) |
| end to end, verified against a weak spec, model wrote code | 1.00 (1–1) |
| end to end, non-trivial spec, model wrote code | 0.00 (0–0) |
| repair loops stopped early (L1 + L2) | 0.00 (0–0) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| end to end, requirement | 16.00 (16–16) |
| specs, requirement | 18.00 (18–18) |

### L1 failures by class

none

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 2.00 (2–2) |

### Specs with exactly one of two components implemented

none

Not end to end in every repetition (2): 3.1.10.3/S3, 3.1.6.3/S5
