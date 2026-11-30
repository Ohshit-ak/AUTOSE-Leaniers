## runs/1995 - gemini/qwen-chain-v12

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 39.00 (36–41) |
| L1 accepted | 38.33 (35–40) |
| L1 chain (two components) | 1.67 (0–3) |
| L1 single (not split) | 35.33 (34–37) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 1.33 (1–2) |
| L2 components implemented | 34.00 (28–38) |
| L2 components total | 40.00 (35–43) |
| end to end | 32.33 (28–35) |
| end to end, chain | 1.00 (0–2) |
| end to end, single | 31.33 (28–33) |
| L1 attempts per split spec | 3.33 (2.33–5.00) |
| minutes | 10.40 (9.65–11.31) |
| weak specs (satisfied by copies and constants) | 17.00 (12–20) |
| end to end, non-trivial spec | 16.00 (15–17) |
| weak specs that only pass data through (copy-ok) | 0.33 (0–1) |
| end to end, copy-ok spec | 0.33 (0–1) |
| L2 implemented by the harness skeleton alone | 22.67 (19–25) |
| L2 implemented with the model | 11.33 (3–17) |
| L2 result fields written by the harness | 45.00 (41–50) |
| L2 result fields written by the model | 16.33 (4–23) |
| end to end, non-trivial spec, model wrote code | 4.33 (2–6) |
| repair loops stopped early (L1 + L2) | 3.33 (1–6) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.17 (5.00–5.33) (in 2 of 3 repetitions) |
| end to end, requirement | 32.33 (28–35) |
| specs, requirement | 39.00 (36–41) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 0.67 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 5.00 (4–6) |
| unknown-field | 0.33 (0–1) |
| syntax | 0.33 (0–1) |
| type-error | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | 4.2.4.1/I6 | second (`ReconstructOutputContract`) | po3 | — |
| rep3 | 4.2.4.2/I4 | first (`ComputeRecoveryModeContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| single-step spec (not split now) | 1.67 (0–3) |

Not end to end in every repetition (0): none

## runs/1995 - gemini/qwen-chain-v12-on-v11

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 37.00 (37–37) |
| L1 accepted | 36.00 (35–37) |
| L1 chain (two components) | 2.33 (2–3) |
| L1 single (not split) | 30.00 (30–30) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 3.67 (3–4) |
| L2 components implemented | 30.33 (29–32) |
| L2 components total | 38.33 (37–40) |
| end to end | 28.00 (27–29) |
| end to end, chain | 1.67 (1–2) |
| end to end, single | 26.33 (25–27) |
| L1 attempts per split spec | 2.22 (1.33–3.00) |
| minutes | 13.80 (13.24–14.15) |
| weak specs (satisfied by copies and constants) | 19.00 (19–19) |
| end to end, non-trivial spec | 12.00 (11–13) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 20.67 (20–21) |
| L2 implemented with the model | 9.67 (8–11) |
| L2 result fields written by the harness | 44.33 (43–46) |
| L2 result fields written by the model | 17.67 (16–19) |
| end to end, non-trivial spec, model wrote code | 2.00 (1–3) |
| repair loops stopped early (L1 + L2) | 2.67 (2–3) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 28.00 (27–29) |
| specs, requirement | 37.00 (37–37) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 1.00 (0–2) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 8.00 (8–8) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 4.2.4.2/I3 | second (`FinalizeContract`) | po3 | — |
| rep2 | 4.2.4.2/I3 | second (`FinalizeContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 2.33 (2–3) |

Not end to end in every repetition (8): 2.10/S4, 2.7.1/S6, 3.2.3/S1, 3.2.5/S6, 3.3.1/S6, 3.3.4.1/I1, 4.2.4.2/I3, 4.3.1.2.1/I4

## runs/1995 - gemini/qwen-chain-v12-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 39.00 (36–41) |
| L1 accepted | 39.00 (36–41) |
| L1 chain (two components) | 1.67 (1–2) |
| L1 single (not split) | 35.33 (34–37) |
| L1 single-fallback | 1.00 (0–2) |
| L1 not decomposable (identity split → single) | 1.00 (1–1) |
| L2 components implemented | 34.33 (30–38) |
| L2 components total | 40.67 (37–43) |
| end to end | 32.67 (29–36) |
| end to end, chain | 1.33 (1–2) |
| end to end, single | 31.33 (28–34) |
| L1 attempts per split spec | 2.89 (2.67–3.00) |
| minutes | 10.17 (8.33–13.27) |
| weak specs (satisfied by copies and constants) | 17.00 (12–20) |
| end to end, non-trivial spec | 16.00 (14–18) |
| weak specs that only pass data through (copy-ok) | 0.33 (0–1) |
| end to end, copy-ok spec | 0.33 (0–1) |
| L2 implemented by the harness skeleton alone | 23.00 (19–27) |
| L2 implemented with the model | 11.33 (3–16) |
| L2 result fields written by the harness | 46.67 (42–51) |
| L2 result fields written by the model | 17.00 (4–25) |
| end to end, non-trivial spec, model wrote code | 4.00 (2–5) |
| repair loops stopped early (L1 + L2) | 2.33 (2–3) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 32.67 (29–36) |
| specs, requirement | 39.00 (36–41) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 1.00 (0–2) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 5.00 (4–6) |
| unknown-field | 0.67 (0–2) |
| syntax | 0.33 (0–1) |
| type-error | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | 4.2.4.1/I6 | second (`FormatOutputContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 1.00 (0–2) |
| single-step spec (not split now) | 0.67 (0–1) |

Not end to end in every repetition (0): none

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
| end to end, non-trivial spec | 10.67 (10–11) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 20.33 (20–21) |
| L2 implemented with the model | 8.67 (7–10) |
| L2 result fields written by the harness | 42.67 (42–43) |
| L2 result fields written by the model | 17.00 (14–19) |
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

## runs/1995 - gemini/qwen-chain-v5-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 37.00 (37–37) |
| L1 accepted | 37.00 (37–37) |
| L1 chain (two components) | 1.67 (1–2) |
| L1 single (not split) | 30.00 (30–30) |
| L1 single-fallback | 2.33 (2–3) |
| L1 not decomposable (identity split → single) | 3.00 (3–3) |
| L2 components implemented | 31.00 (30–32) |
| L2 components total | 38.67 (38–39) |
| end to end | 29.33 (29–30) |
| end to end, chain | 1.33 (1–2) |
| end to end, single | 28.00 (28–28) |
| L1 attempts per split spec | 3.25 (3.00–3.50) |
| minutes | 13.06 (11.86–14.61) |
| weak specs (satisfied by copies and constants) | 19.00 (19–19) |
| end to end, non-trivial spec | 12.00 (12–12) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 20.33 (20–21) |
| L2 implemented with the model | 10.67 (10–11) |
| L2 result fields written by the harness | 44.33 (44–45) |
| L2 result fields written by the model | 20.00 (19–21) |
| end to end, non-trivial spec, model wrote code | 2.00 (2–2) |
| repair loops stopped early (L1 + L2) | 1.67 (1–2) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 29.33 (29–30) |
| specs, requirement | 37.00 (37–37) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 2.33 (2–3) |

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

Not end to end in every repetition (7): 2.10/S4, 2.7.1/S6, 3.2.3/S1, 3.2.5/S6, 3.3.1/S6, 4.2.2.1/S3, 4.3.1.2.1/I4
