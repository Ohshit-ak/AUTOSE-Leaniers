## runs/2007-ertms/qwen-chain-v5-weak2

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 37.00 (37–37) |
| L1 accepted | 36.00 (35–37) |
| L1 chain (two components) | 1.67 (1–2) |
| L1 single (not split) | 33.00 (33–33) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 1.33 (1–2) |
| L2 components implemented | 31.67 (30–33) |
| L2 components total | 37.67 (36–39) |
| end to end | 30.67 (30–31) |
| end to end, chain | 0.33 (0–1) |
| end to end, single | 30.33 (30–31) |
| L1 attempts per split spec | 3.39 (2.50–4.00) |
| minutes | 7.49 (5.84–9.55) |
| weak specs (satisfied by copies and constants) | 24.00 (24–24) |
| end to end, non-trivial or copy-ok spec (headline) | 10.00 (9–11) |
| end to end, verified against a weak spec | 20.67 (20–21) |
| end to end, non-trivial spec | 8.00 (7–9) |
| weak specs that only pass data through (copy-ok) | 2.00 (2–2) |
| end to end, copy-ok spec | 2.00 (2–2) |
| L2 implemented by the harness skeleton alone | 29.33 (29–30) |
| L2 implemented with the model | 2.33 (1–3) |
| L2 result fields written by the harness | 47.67 (44–52) |
| L2 result fields written by the model | 2.67 (1–4) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 2.00 (1–3) |
| end to end, verified against a weak spec, model wrote code | 0.00 (0–0) |
| end to end, non-trivial spec, model wrote code | 2.00 (1–3) |
| repair loops stopped early (L1 + L2) | 3.33 (3–4) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.67 (5.00–6.00) |
| end to end, requirement | 30.67 (30–31) |
| specs, requirement | 37.00 (37–37) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 1.00 (0–2) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 5.33 (3–7) |
| unknown-name | 0.33 (0–1) |
| unknown-field | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 4.4.1.2 | second (`ApplyPowerLevelsContract`) | po3 | — |
| rep2 | 4.4.7.1 | second (`ApplySpeedContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 1.67 (1–2) |

Not end to end in every repetition (5): 4.1.1.4a, 4.1.2.14b, 4.3.3.3, 4.4.7.1, 5.2.1.2c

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
| end to end, non-trivial or copy-ok spec (headline) | 8.33 (8–9) |
| end to end, verified against a weak spec | 20.00 (20–20) |
| end to end, non-trivial spec | 6.33 (6–7) |
| weak specs that only pass data through (copy-ok) | 2.00 (2–2) |
| end to end, copy-ok spec | 2.00 (2–2) |
| L2 implemented by the harness skeleton alone | 23.00 (23–23) |
| L2 implemented with the model | 5.33 (5–6) |
| L2 result fields written by the harness | 38.67 (38–39) |
| L2 result fields written by the model | 7.00 (6–8) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 3.33 (3–4) |
| end to end, verified against a weak spec, model wrote code | 2.00 (2–2) |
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
