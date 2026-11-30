## runs/1998 - themas/qwen-chain-v12

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 19.33 (19–20) |
| L1 accepted | 19.33 (19–20) |
| L1 chain (two components) | 0.67 (0–1) |
| L1 single (not split) | 17.00 (16–18) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 1.67 (1–3) |
| L2 components implemented | 15.33 (14–17) |
| L2 components total | 20.00 (19–21) |
| end to end | 14.67 (13–16) |
| end to end, chain | 0.67 (0–1) |
| end to end, single | 14.00 (12–15) |
| L1 attempts per split spec | 0.67 (0.00–1.00) |
| minutes | 5.58 (4.46–6.88) |
| weak specs (satisfied by copies and constants) | 5.33 (5–6) |
| end to end, non-trivial spec | 9.67 (8–11) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 11.33 (10–12) |
| L2 implemented with the model | 4.00 (2–5) |
| L2 result fields written by the harness | 19.67 (17–23) |
| L2 result fields written by the model | 4.67 (2–6) |
| end to end, non-trivial spec, model wrote code | 3.67 (2–5) |
| repair loops stopped early (L1 + L2) | 3.00 (2–4) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) (in 2 of 3 repetitions) |
| end to end, requirement | 14.67 (13–16) |
| specs, requirement | 19.33 (19–20) |

### L1 failures by class

none

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 3.67 (3–4) |
| unknown-field | 0.67 (0–2) |
| type-error | 0.33 (0–1) |

### Specs with exactly one of two components implemented

none

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 0.33 (0–1) |
| single-step spec (not split now) | 0.33 (0–1) |

Not end to end in every repetition (2): 3.1.10.3/S3, 3.1.5.1.3/S4

## runs/1998 - themas/qwen-chain-v12-on-v11

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 18.00 (18–18) |
| L1 accepted | 18.00 (18–18) |
| L1 chain (two components) | 0.00 (0–0) |
| L1 single (not split) | 18.00 (18–18) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 0.00 (0–0) |
| L2 components implemented | 17.00 (17–17) |
| L2 components total | 18.00 (18–18) |
| end to end | 17.00 (17–17) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 17.00 (17–17) |
| L1 attempts per split spec | 0.00 (0.00–0.00) |
| minutes | 1.57 (1.50–1.64) |
| weak specs (satisfied by copies and constants) | 13.00 (13–13) |
| end to end, non-trivial spec | 4.00 (4–4) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 16.00 (16–16) |
| L2 implemented with the model | 1.00 (1–1) |
| L2 result fields written by the harness | 24.00 (24–24) |
| L2 result fields written by the model | 1.00 (1–1) |
| end to end, non-trivial spec, model wrote code | 0.00 (0–0) |
| repair loops stopped early (L1 + L2) | 0.00 (0–0) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| end to end, requirement | 17.00 (17–17) |
| specs, requirement | 18.00 (18–18) |

### L1 failures by class

none

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 1.00 (1–1) |

### Specs with exactly one of two components implemented

none

Not end to end in every repetition (1): 3.1.10.3/S3

## runs/1998 - themas/qwen-chain-v12-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 19.33 (19–20) |
| L1 accepted | 19.33 (19–20) |
| L1 chain (two components) | 0.67 (0–1) |
| L1 single (not split) | 17.00 (16–18) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 1.67 (1–3) |
| L2 components implemented | 15.33 (14–17) |
| L2 components total | 20.00 (19–21) |
| end to end | 14.67 (13–16) |
| end to end, chain | 0.67 (0–1) |
| end to end, single | 14.00 (12–15) |
| L1 attempts per split spec | 0.67 (0.00–1.00) |
| minutes | 5.70 (4.39–6.98) |
| weak specs (satisfied by copies and constants) | 5.33 (5–6) |
| end to end, non-trivial spec | 9.67 (8–11) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 11.33 (10–12) |
| L2 implemented with the model | 4.00 (2–5) |
| L2 result fields written by the harness | 19.67 (17–23) |
| L2 result fields written by the model | 4.67 (2–6) |
| end to end, non-trivial spec, model wrote code | 3.67 (2–5) |
| repair loops stopped early (L1 + L2) | 2.67 (1–4) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) (in 2 of 3 repetitions) |
| end to end, requirement | 14.67 (13–16) |
| specs, requirement | 19.33 (19–20) |

### L1 failures by class

none

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 3.67 (3–4) |
| unknown-field | 0.67 (0–2) |
| type-error | 0.33 (0–1) |

### Specs with exactly one of two components implemented

none

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 0.33 (0–1) |
| single-step spec (not split now) | 0.33 (0–1) |

Not end to end in every repetition (2): 3.1.10.3/S3, 3.1.5.1.3/S4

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
| end to end, non-trivial spec | 4.00 (4–4) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 15.00 (15–15) |
| L2 implemented with the model | 1.00 (1–1) |
| L2 result fields written by the harness | 23.00 (23–23) |
| L2 result fields written by the model | 1.00 (1–1) |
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

## runs/1998 - themas/qwen-chain-v5-fallback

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
| minutes | 3.32 (2.55–4.71) |
| weak specs (satisfied by copies and constants) | 13.00 (13–13) |
| end to end, non-trivial spec | 4.00 (4–4) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 15.00 (15–15) |
| L2 implemented with the model | 1.00 (1–1) |
| L2 result fields written by the harness | 23.00 (23–23) |
| L2 result fields written by the model | 1.00 (1–1) |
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
