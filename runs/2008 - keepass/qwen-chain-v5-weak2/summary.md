## runs/2008 - keepass/qwen-chain-v5-weak2

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 22.00 (22–22) |
| L1 accepted | 21.33 (21–22) |
| L1 chain (two components) | 0.00 (0–0) |
| L1 single (not split) | 20.00 (20–20) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 1.33 (1–2) |
| L2 components implemented | 13.67 (13–14) |
| L2 components total | 21.33 (21–22) |
| end to end | 13.67 (13–14) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 13.67 (13–14) |
| L1 attempts per split spec | 3.33 (0.00–5.00) |
| minutes | 10.33 (8.75–12.02) |
| weak specs (satisfied by copies and constants) | 9.00 (9–9) |
| end to end, non-trivial or copy-ok spec (headline) | 6.67 (6–7) |
| end to end, verified against a weak spec | 7.00 (7–7) |
| end to end, non-trivial spec | 6.67 (6–7) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 10.00 (10–10) |
| L2 implemented with the model | 3.67 (3–4) |
| L2 result fields written by the harness | 16.00 (16–16) |
| L2 result fields written by the model | 5.33 (4–6) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 2.67 (2–3) |
| end to end, verified against a weak spec, model wrote code | 1.00 (1–1) |
| end to end, non-trivial spec, model wrote code | 2.67 (2–3) |
| repair loops stopped early (L1 + L2) | 3.33 (2–5) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| end to end, requirement | 13.67 (13–14) |
| specs, requirement | 22.00 (22–22) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 0.33 (0–1) |
| po1 | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 5.33 (4–7) |
| type-error | 1.67 (1–2) |
| unknown-field | 0.33 (0–1) |
| syntax | 0.33 (0–1) |

### Specs with exactly one of two components implemented

none

Not end to end in every repetition (8): 2.5/I4, 3.10.1/S4, 3.12.1/S1, 3.13.1/S1, 3.14.1/S1, 3.4.1/S4, 3.5.1/S4, 3.9.1/S3

## runs/2008 - keepass/qwen-chain-v5

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 19.00 (19–19) |
| L1 accepted | 19.00 (19–19) |
| L1 chain (two components) | 0.00 (0–0) |
| L1 single (not split) | 19.00 (19–19) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 0.00 (0–0) |
| L2 components implemented | 16.00 (16–16) |
| L2 components total | 19.00 (19–19) |
| end to end | 16.00 (16–16) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 16.00 (16–16) |
| L1 attempts per split spec | 0.00 (0.00–0.00) |
| minutes | 4.60 (3.12–6.84) |
| weak specs (satisfied by copies and constants) | 12.00 (12–12) |
| end to end, non-trivial or copy-ok spec (headline) | 5.00 (5–5) |
| end to end, verified against a weak spec | 11.00 (11–11) |
| end to end, non-trivial spec | 5.00 (5–5) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 10.00 (10–10) |
| L2 implemented with the model | 6.00 (6–6) |
| L2 result fields written by the harness | 26.00 (26–26) |
| L2 result fields written by the model | 8.00 (8–8) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 1.00 (1–1) |
| end to end, verified against a weak spec, model wrote code | 5.00 (5–5) |
| end to end, non-trivial spec, model wrote code | 1.00 (1–1) |
| repair loops stopped early (L1 + L2) | 0.67 (0–2) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| end to end, requirement | 16.00 (16–16) |
| specs, requirement | 19.00 (19–19) |

### L1 failures by class

none

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| type-error | 1.67 (1–2) |
| po3 | 1.00 (1–1) |
| syntax | 0.33 (0–1) |

### Specs with exactly one of two components implemented

none

Not end to end in every repetition (3): 3.13.1/S1, 3.15.1/I3, 3.9.1/S3
