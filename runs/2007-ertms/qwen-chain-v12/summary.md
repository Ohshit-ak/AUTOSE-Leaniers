## runs/2007-ertms/qwen-chain-v12

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 35.00 (34–36) |
| L1 accepted | 33.67 (32–36) |
| L1 chain (two components) | 0.67 (0–1) |
| L1 single (not split) | 31.00 (30–32) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 2.00 (0–3) |
| L2 components implemented | 29.67 (27–32) |
| L2 components total | 34.33 (33–37) |
| end to end | 29.00 (27–31) |
| end to end, chain | 0.33 (0–1) |
| end to end, single | 28.67 (27–31) |
| L1 attempts per split spec | 3.89 (3.00–5.00) |
| minutes | 8.19 (6.43–10.42) |
| weak specs (satisfied by copies and constants) | 22.00 (21–23) |
| end to end, non-trivial spec | 7.33 (5–9) |
| weak specs that only pass data through (copy-ok) | 3.00 (3–3) |
| end to end, copy-ok spec | 3.00 (3–3) |
| L2 implemented by the harness skeleton alone | 26.00 (22–30) |
| L2 implemented with the model | 3.67 (2–5) |
| L2 result fields written by the harness | 40.33 (35–46) |
| L2 result fields written by the model | 5.67 (4–8) |
| end to end, non-trivial spec, model wrote code | 1.00 (0–2) |
| repair loops stopped early (L1 + L2) | 4.00 (4–4) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) (in 2 of 3 repetitions) |
| end to end, requirement | 29.00 (27–31) |
| specs, requirement | 35.00 (34–36) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 1.33 (0–2) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 4.33 (3–6) |
| unknown-name | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 4.3.2.7 | first (`ComputeStoppingPointContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 0.33 (0–1) |
| single-step spec (not split now) | 0.33 (0–1) |

Not end to end in every repetition (1): 4.3.2.7

## runs/2007-ertms/qwen-chain-v12-on-v11

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 36.00 (36–36) |
| L1 accepted | 35.00 (35–35) |
| L1 chain (two components) | 0.00 (0–0) |
| L1 single (not split) | 33.00 (33–33) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 2.00 (2–2) |
| L2 components implemented | 30.00 (30–30) |
| L2 components total | 35.00 (35–35) |
| end to end | 30.00 (30–30) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 30.00 (30–30) |
| L1 attempts per split spec | 4.67 (4–5) |
| minutes | 9.96 (8.79–11.47) |
| weak specs (satisfied by copies and constants) | 24.00 (24–24) |
| end to end, non-trivial spec | 6.00 (6–6) |
| weak specs that only pass data through (copy-ok) | 3.00 (3–3) |
| end to end, copy-ok spec | 3.00 (3–3) |
| L2 implemented by the harness skeleton alone | 24.00 (24–24) |
| L2 implemented with the model | 6.00 (6–6) |
| L2 result fields written by the harness | 50.67 (50–51) |
| L2 result fields written by the model | 9.33 (9–10) |
| end to end, non-trivial spec, model wrote code | 3.00 (3–3) |
| repair loops stopped early (L1 + L2) | 3.67 (3–5) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| end to end, requirement | 30.00 (30–30) |
| specs, requirement | 36.00 (36–36) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 1.00 (1–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 4.67 (4–5) |
| unknown-field | 0.33 (0–1) |

### Specs with exactly one of two components implemented

none

Not end to end in every repetition (5): 4.1.2.14b, 4.1.5.1b, 4.1.5.5, 4.3.3.2d, 4.3.3.3

## runs/2007-ertms/qwen-chain-v12-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 35.00 (34–36) |
| L1 accepted | 35.00 (34–36) |
| L1 chain (two components) | 1.00 (1–1) |
| L1 single (not split) | 31.00 (30–32) |
| L1 single-fallback | 1.00 (0–2) |
| L1 not decomposable (identity split → single) | 2.00 (0–3) |
| L2 components implemented | 30.67 (29–32) |
| L2 components total | 36.00 (35–37) |
| end to end | 29.67 (28–31) |
| end to end, chain | 0.33 (0–1) |
| end to end, single | 29.33 (28–31) |
| L1 attempts per split spec | 3.61 (3.00–4.50) |
| minutes | 8.98 (7.23–11.99) |
| weak specs (satisfied by copies and constants) | 22.00 (21–23) |
| end to end, non-trivial spec | 7.67 (5–9) |
| weak specs that only pass data through (copy-ok) | 3.00 (3–3) |
| end to end, copy-ok spec | 3.00 (3–3) |
| L2 implemented by the harness skeleton alone | 26.00 (22–30) |
| L2 implemented with the model | 4.67 (2–7) |
| L2 result fields written by the harness | 41.33 (37–46) |
| L2 result fields written by the model | 7.67 (4–12) |
| end to end, non-trivial spec, model wrote code | 1.33 (0–3) |
| repair loops stopped early (L1 + L2) | 3.33 (3–4) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 29.67 (28–31) |
| specs, requirement | 35.00 (34–36) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 1.00 (0–2) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 5.00 (4–7) |
| unknown-name | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 4.3.2.7 | first (`ComputeStoppingPointContract`) | po3 | — |
| rep2 | 4.3.2.7 | second (`DetermineStoppabilityContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 0.33 (0–1) |
| single-step spec (not split now) | 0.33 (0–1) |
| visibility | 0.33 (0–1) |

Not end to end in every repetition (1): 4.3.2.7

## runs/2007-ertms/qwen-chain-v5

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 36.00 (36–36) |
| L1 accepted | 35.67 (35–36) |
| L1 chain (two components) | 0.00 (0–0) |
| L1 single (not split) | 33.00 (33–33) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 2.67 (2–3) |
| L2 components implemented | 28.33 (28–29) |
| L2 components total | 35.67 (35–36) |
| end to end | 28.33 (28–29) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 28.33 (28–29) |
| L1 attempts per split spec | 1.00 (0.00–3.00) |
| minutes | 6.79 (6.00–7.73) |
| weak specs (satisfied by copies and constants) | 23.00 (23–23) |
| end to end, non-trivial spec | 6.33 (6–7) |
| weak specs that only pass data through (copy-ok) | 3.00 (3–3) |
| end to end, copy-ok spec | 3.00 (3–3) |
| L2 implemented by the harness skeleton alone | 23.00 (23–23) |
| L2 implemented with the model | 5.33 (5–6) |
| L2 result fields written by the harness | 38.67 (38–39) |
| L2 result fields written by the model | 7.00 (6–8) |
| end to end, non-trivial spec, model wrote code | 3.33 (3–4) |
| repair loops stopped early (L1 + L2) | 4.67 (4–6) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| end to end, requirement | 28.33 (28–29) |
| specs, requirement | 36.00 (36–36) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 6.67 (6–8) |
| unknown-field | 0.67 (0–1) |

### Specs with exactly one of two components implemented

none

Not end to end in every repetition (7): 4.1.1.3a#2, 4.1.2.14b, 4.1.5.1b, 4.1.5.5, 4.3.10.7, 4.3.3.2d, 4.3.3.3

## runs/2007-ertms/qwen-chain-v5-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 36.00 (36–36) |
| L1 accepted | 36.00 (36–36) |
| L1 chain (two components) | 0.00 (0–0) |
| L1 single (not split) | 33.00 (33–33) |
| L1 single-fallback | 0.67 (0–1) |
| L1 not decomposable (identity split → single) | 2.33 (2–3) |
| L2 components implemented | 29.00 (29–29) |
| L2 components total | 36.00 (36–36) |
| end to end | 29.00 (29–29) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 29.00 (29–29) |
| L1 attempts per split spec | 2.67 (0.00–5.00) |
| minutes | 13.37 (8.76–17.42) |
| weak specs (satisfied by copies and constants) | 23.00 (23–23) |
| end to end, non-trivial spec | 7.00 (7–7) |
| weak specs that only pass data through (copy-ok) | 3.00 (3–3) |
| end to end, copy-ok spec | 3.00 (3–3) |
| L2 implemented by the harness skeleton alone | 23.00 (23–23) |
| L2 implemented with the model | 6.00 (6–6) |
| L2 result fields written by the harness | 39.00 (39–39) |
| L2 result fields written by the model | 8.00 (8–8) |
| end to end, non-trivial spec, model wrote code | 4.00 (4–4) |
| repair loops stopped early (L1 + L2) | 4.33 (4–5) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| end to end, requirement | 29.00 (29–29) |
| specs, requirement | 36.00 (36–36) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 0.67 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 6.00 (6–6) |
| unknown-field | 1.00 (1–1) |

### Specs with exactly one of two components implemented

none

Not end to end in every repetition (7): 4.1.1.3a#2, 4.1.2.14b, 4.1.5.1b, 4.1.5.5, 4.3.10.7, 4.3.3.2d, 4.3.3.3
