## runs/2008 - keepass/qwen-chain-v12

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 22.33 (21–24) |
| L1 accepted | 22.33 (21–24) |
| L1 chain (two components) | 0.67 (0–1) |
| L1 single (not split) | 19.33 (18–22) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 2.33 (0–5) |
| L2 components implemented | 17.67 (15–20) |
| L2 components total | 23.00 (22–25) |
| end to end | 17.00 (15–19) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 17.00 (15–19) |
| L1 attempts per split spec | 1.33 (0.00–3.00) |
| minutes | 7.53 (6.11–9.92) |
| weak specs (satisfied by copies and constants) | 10.33 (8–13) |
| end to end, non-trivial spec | 6.67 (6–7) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 13.00 (12–14) |
| L2 implemented with the model | 4.67 (3–6) |
| L2 result fields written by the harness | 28.67 (19–38) |
| L2 result fields written by the model | 11.33 (9–13) |
| end to end, non-trivial spec, model wrote code | 1.00 (1–1) |
| repair loops stopped early (L1 + L2) | 2.33 (1–3) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) (in 2 of 3 repetitions) |
| end to end, requirement | 17.00 (15–19) |
| specs, requirement | 22.33 (21–24) |

### L1 failures by class

none

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 4.33 (2–6) |
| type-error | 1.00 (0–2) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | 3.13.3/S1 | first (`DeleteEntryContract`) | po3 | — |
| rep3 | 3.9.1/S3 | first (`ComputeFoundContract`) | type-error | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 0.33 (0–1) |
| single-step spec (not split now) | 0.33 (0–1) |

Not end to end in every repetition (1): 3.4.1/S4

## runs/2008 - keepass/qwen-chain-v12-on-v11

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 19.00 (19–19) |
| L1 accepted | 19.00 (19–19) |
| L1 chain (two components) | 0.00 (0–0) |
| L1 single (not split) | 19.00 (19–19) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 0.00 (0–0) |
| L2 components implemented | 16.00 (15–17) |
| L2 components total | 19.00 (19–19) |
| end to end | 16.00 (15–17) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 16.00 (15–17) |
| L1 attempts per split spec | 0.00 (0.00–0.00) |
| minutes | 4.54 (3.63–6.34) |
| weak specs (satisfied by copies and constants) | 12.00 (12–12) |
| end to end, non-trivial spec | 5.33 (5–6) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 0.67 (0–1) |
| L2 implemented by the harness skeleton alone | 10.00 (10–10) |
| L2 implemented with the model | 6.00 (5–7) |
| L2 result fields written by the harness | 26.00 (26–26) |
| L2 result fields written by the model | 7.67 (6–9) |
| end to end, non-trivial spec, model wrote code | 1.33 (1–2) |
| repair loops stopped early (L1 + L2) | 1.33 (1–2) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| end to end, requirement | 16.00 (15–17) |
| specs, requirement | 19.00 (19–19) |

### L1 failures by class

none

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 1.67 (1–2) |
| type-error | 1.00 (1–1) |
| syntax | 0.33 (0–1) |

### Specs with exactly one of two components implemented

none

Not end to end in every repetition (2): 3.13.1/S1, 3.9.1/S3

## runs/2008 - keepass/qwen-chain-v12-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 22.33 (21–24) |
| L1 accepted | 22.33 (21–24) |
| L1 chain (two components) | 0.33 (0–1) |
| L1 single (not split) | 19.33 (18–22) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 2.67 (0–6) |
| L2 components implemented | 17.00 (14–19) |
| L2 components total | 22.67 (22–24) |
| end to end | 16.67 (14–19) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 16.67 (14–19) |
| L1 attempts per split spec | 0.33 (0.00–1.00) |
| minutes | 7.19 (4.24–9.85) |
| weak specs (satisfied by copies and constants) | 10.33 (8–13) |
| end to end, non-trivial spec | 6.67 (6–7) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 12.67 (12–13) |
| L2 implemented with the model | 4.33 (2–6) |
| L2 result fields written by the harness | 28.00 (19–36) |
| L2 result fields written by the model | 10.33 (8–13) |
| end to end, non-trivial spec, model wrote code | 1.00 (1–1) |
| repair loops stopped early (L1 + L2) | 3.33 (1–5) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (in 1 of 3 repetitions) |
| end to end, requirement | 16.67 (14–19) |
| specs, requirement | 22.33 (21–24) |

### L1 failures by class

none

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 4.67 (2–7) |
| type-error | 0.67 (0–1) |
| unknown-field | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep3 | 3.9.1/S3 | first (`ComputeFoundContract`) | unknown-field | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| single-step spec (not split now) | 0.33 (0–1) |

Not end to end in every repetition (1): 3.4.1/S4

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
| end to end, non-trivial spec | 5.00 (5–5) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 10.00 (10–10) |
| L2 implemented with the model | 6.00 (6–6) |
| L2 result fields written by the harness | 26.00 (26–26) |
| L2 result fields written by the model | 8.00 (8–8) |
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

## runs/2008 - keepass/qwen-chain-v5-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 19.00 (19–19) |
| L1 accepted | 19.00 (19–19) |
| L1 chain (two components) | 0.00 (0–0) |
| L1 single (not split) | 19.00 (19–19) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 0.00 (0–0) |
| L2 components implemented | 15.67 (15–16) |
| L2 components total | 19.00 (19–19) |
| end to end | 15.67 (15–16) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 15.67 (15–16) |
| L1 attempts per split spec | 0.00 (0.00–0.00) |
| minutes | 3.84 (2.44–5.98) |
| weak specs (satisfied by copies and constants) | 12.00 (12–12) |
| end to end, non-trivial spec | 5.00 (5–5) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 0.67 (0–1) |
| L2 implemented by the harness skeleton alone | 10.00 (10–10) |
| L2 implemented with the model | 5.67 (5–6) |
| L2 result fields written by the harness | 26.00 (26–26) |
| L2 result fields written by the model | 7.33 (6–8) |
| end to end, non-trivial spec, model wrote code | 1.00 (1–1) |
| repair loops stopped early (L1 + L2) | 1.00 (1–1) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| end to end, requirement | 15.67 (15–16) |
| specs, requirement | 19.00 (19–19) |

### L1 failures by class

none

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 1.67 (1–2) |
| type-error | 1.00 (1–1) |
| syntax | 0.67 (0–1) |

### Specs with exactly one of two components implemented

none

Not end to end in every repetition (3): 3.13.1/S1, 3.15.1/I3, 3.9.1/S3
