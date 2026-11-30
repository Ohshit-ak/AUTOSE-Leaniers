## runs/0000 - cctns/qwen-chain-v12

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 13.33 (11–17) |
| L1 accepted | 12.67 (11–16) |
| L1 chain (two components) | 0.67 (0–2) |
| L1 single (not split) | 11.67 (10–14) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 0.33 (0–1) |
| L2 components implemented | 11.00 (8–14) |
| L2 components total | 13.33 (11–18) |
| end to end | 10.67 (8–13) |
| end to end, chain | 0.33 (0–1) |
| end to end, single | 10.33 (8–12) |
| L1 attempts per split spec | 2.78 (0.00–5.00) |
| minutes | 3.79 (1.40–5.78) |
| weak specs (satisfied by copies and constants) | 6.67 (5–8) |
| end to end, non-trivial spec | 5.00 (3–7) |
| weak specs that only pass data through (copy-ok) | 1.67 (1–2) |
| end to end, copy-ok spec | 1.67 (1–2) |
| L2 implemented by the harness skeleton alone | 7.00 (5–9) |
| L2 implemented with the model | 4.00 (3–5) |
| L2 result fields written by the harness | 15.00 (11–22) |
| L2 result fields written by the model | 8.00 (5–10) |
| end to end, non-trivial spec, model wrote code | 2.00 (1–3) |
| repair loops stopped early (L1 + L2) | 1.00 (0–2) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.50 (in 1 of 3 repetitions) |
| end to end, requirement | 10.67 (8–13) |
| specs, requirement | 13.33 (11–17) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| type-error | 0.67 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 1.33 (0–2) |
| type-error | 0.67 (0–1) |
| syntax | 0.33 (0–1) |

### Specs with exactly one of two components implemented

none

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| single-step spec (not split now) | 0.33 (0–1) |
| visibility | 0.33 (0–1) |

Not end to end in every repetition (0): none

## runs/0000 - cctns/qwen-chain-v12-on-v11

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 13.00 (13–13) |
| L1 accepted | 12.33 (12–13) |
| L1 chain (two components) | 0.00 (0–0) |
| L1 single (not split) | 10.00 (10–10) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 2.33 (2–3) |
| L2 components implemented | 9.00 (9–9) |
| L2 components total | 12.33 (12–13) |
| end to end | 9.00 (9–9) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 9.00 (9–9) |
| L1 attempts per split spec | 3.33 (0.00–5.00) |
| minutes | 4.85 (4.70–4.96) |
| weak specs (satisfied by copies and constants) | 5.00 (5–5) |
| end to end, non-trivial spec | 4.00 (4–4) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 4.00 (4–4) |
| L2 implemented with the model | 5.00 (5–5) |
| L2 result fields written by the harness | 9.00 (9–9) |
| L2 result fields written by the model | 8.00 (8–8) |
| end to end, non-trivial spec, model wrote code | 2.00 (2–2) |
| repair loops stopped early (L1 + L2) | 2.33 (2–3) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| end to end, requirement | 9.00 (9–9) |
| specs, requirement | 13.00 (13–13) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 0.67 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 2.67 (2–3) |
| unknown-field | 0.67 (0–1) |

### Specs with exactly one of two components implemented

none

Not end to end in every repetition (4): 3/registration/S1, 4/ease-of-use/R7, 4/ease-of-use/R9, 4/performance-and-scalability/R4

## runs/0000 - cctns/qwen-chain-v12-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 13.33 (11–17) |
| L1 accepted | 13.33 (11–17) |
| L1 chain (two components) | 0.67 (0–2) |
| L1 single (not split) | 11.67 (10–14) |
| L1 single-fallback | 0.33 (0–1) |
| L1 not decomposable (identity split → single) | 0.67 (0–1) |
| L2 components implemented | 10.67 (8–13) |
| L2 components total | 14.00 (11–19) |
| end to end | 10.33 (8–12) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 10.33 (8–12) |
| L1 attempts per split spec | 2.33 (0.00–4.00) |
| minutes | 4.12 (1.35–6.77) |
| weak specs (satisfied by copies and constants) | 6.67 (5–8) |
| end to end, non-trivial spec | 5.00 (3–7) |
| weak specs that only pass data through (copy-ok) | 1.67 (1–2) |
| end to end, copy-ok spec | 1.67 (1–2) |
| L2 implemented by the harness skeleton alone | 7.00 (5–9) |
| L2 implemented with the model | 3.67 (3–4) |
| L2 result fields written by the harness | 14.67 (11–21) |
| L2 result fields written by the model | 7.67 (5–10) |
| end to end, non-trivial spec, model wrote code | 2.00 (1–3) |
| repair loops stopped early (L1 + L2) | 1.33 (0–3) |
| L1 chain with a repaired second `pre` | 0.33 (0–1) |
| strength of chain architectures (of 6) | 5.00 (in 1 of 3 repetitions) |
| end to end, requirement | 10.33 (8–12) |
| specs, requirement | 13.33 (11–17) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 2.00 (0–3) |
| type-error | 1.00 (0–2) |
| syntax | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | 4/usability/R8 | second (`DetermineContentContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 0.67 (0–2) |

Not end to end in every repetition (0): none

## runs/0000 - cctns/qwen-chain-v5

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 13.00 (13–13) |
| L1 accepted | 12.67 (12–13) |
| L1 chain (two components) | 0.00 (0–0) |
| L1 single (not split) | 10.00 (10–10) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 2.67 (2–3) |
| L2 components implemented | 9.67 (9–10) |
| L2 components total | 12.67 (12–13) |
| end to end | 9.67 (9–10) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 9.67 (9–10) |
| L1 attempts per split spec | 1.67 (0.00–5.00) |
| minutes | 3.46 (3.35–3.56) |
| weak specs (satisfied by copies and constants) | 5.00 (5–5) |
| end to end, non-trivial spec | 4.67 (4–5) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 4.00 (4–4) |
| L2 implemented with the model | 5.67 (5–6) |
| L2 result fields written by the harness | 9.67 (9–10) |
| L2 result fields written by the model | 8.67 (8–9) |
| end to end, non-trivial spec, model wrote code | 2.67 (2–3) |
| repair loops stopped early (L1 + L2) | 2.33 (2–3) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| end to end, requirement | 9.67 (9–10) |
| specs, requirement | 13.00 (13–13) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 2.33 (2–3) |
| unknown-field | 0.67 (0–1) |

### Specs with exactly one of two components implemented

none

Not end to end in every repetition (3): 3/registration/S1, 4/ease-of-use/R7, 4/ease-of-use/R9

## runs/0000 - cctns/qwen-chain-v5-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 13.00 (13–13) |
| L1 accepted | 13.00 (13–13) |
| L1 chain (two components) | 0.00 (0–0) |
| L1 single (not split) | 10.00 (10–10) |
| L1 single-fallback | 0.33 (0–1) |
| L1 not decomposable (identity split → single) | 2.67 (2–3) |
| L2 components implemented | 9.33 (9–10) |
| L2 components total | 13.00 (13–13) |
| end to end | 9.33 (9–10) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 9.33 (9–10) |
| L1 attempts per split spec | 1.67 (0.00–5.00) |
| minutes | 4.00 (3.61–4.61) |
| weak specs (satisfied by copies and constants) | 5.00 (5–5) |
| end to end, non-trivial spec | 4.33 (4–5) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 4.00 (4–4) |
| L2 implemented with the model | 5.33 (5–6) |
| L2 result fields written by the harness | 9.33 (9–10) |
| L2 result fields written by the model | 8.33 (8–9) |
| end to end, non-trivial spec, model wrote code | 2.33 (2–3) |
| repair loops stopped early (L1 + L2) | 2.33 (2–3) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| end to end, requirement | 9.33 (9–10) |
| specs, requirement | 13.00 (13–13) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 2.33 (2–3) |
| unknown-field | 1.33 (1–2) |

### Specs with exactly one of two components implemented

none

Not end to end in every repetition (3): 3/registration/S1, 4/ease-of-use/R7, 4/ease-of-use/R9
