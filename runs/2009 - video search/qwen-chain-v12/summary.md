## runs/2009 - video search/qwen-chain-v12

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 16.67 (16–17) |
| L1 accepted | 16.00 (15–17) |
| L1 chain (two components) | 3.67 (3–4) |
| L1 single (not split) | 12.33 (12–13) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 0.00 (0–0) |
| L2 components implemented | 14.00 (12–16) |
| L2 components total | 19.67 (18–21) |
| end to end | 10.33 (9–12) |
| end to end, chain | 2.00 (1–3) |
| end to end, single | 8.33 (8–9) |
| L1 attempts per split spec | 1.73 (1.00–2.20) |
| minutes | 5.75 (5.08–6.99) |
| weak specs (satisfied by copies and constants) | 5.00 (4–6) |
| end to end, non-trivial spec | 5.33 (5–6) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 4.00 (3–5) |
| L2 implemented with the model | 10.00 (8–11) |
| L2 result fields written by the harness | 6.33 (5–7) |
| L2 result fields written by the model | 11.33 (9–13) |
| end to end, non-trivial spec, model wrote code | 5.00 (4–6) |
| repair loops stopped early (L1 + L2) | 2.00 (1–4) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 10.33 (9–12) |
| specs, requirement | 16.67 (16–17) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 0.67 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 4.00 (3–5) |
| syntax | 0.67 (0–1) |
| unknown-field | 0.67 (0–1) |
| type-error | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | REQ-5 | second (`ShowResultsContract`) | po3 | — |
| rep2 | REQ-5 | second (`ShowResultsContract`) | type-error | — |
| rep2 | REQ-1#2 | second (`ShowResultsContract`) | unknown-field | — |
| rep3 | REQ-5 | second (`ShowResultsContract`) | po3 | — |
| rep3 | REQ-1#2 | second (`ShowResultsContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 2.33 (1–4) |
| visibility | 1.00 (0–2) |
| single-step spec (not split now) | 0.33 (0–1) |

Not end to end in every repetition (2): REQ-4, REQ-5

## runs/2009 - video search/qwen-chain-v12-on-v11

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 20.00 (20–20) |
| L1 accepted | 19.67 (19–20) |
| L1 chain (two components) | 3.00 (2–4) |
| L1 single (not split) | 16.00 (16–16) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 0.67 (0–1) |
| L2 components implemented | 16.33 (15–17) |
| L2 components total | 22.67 (21–24) |
| end to end | 13.33 (13–14) |
| end to end, chain | 2.67 (2–3) |
| end to end, single | 10.67 (10–11) |
| L1 attempts per split spec | 1.75 (1.25–2.67) |
| minutes | 9.18 (8.50–10.46) |
| weak specs (satisfied by copies and constants) | 6.00 (6–6) |
| end to end, non-trivial spec | 7.33 (7–8) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 4.67 (3–6) |
| L2 implemented with the model | 11.67 (11–12) |
| L2 result fields written by the harness | 8.33 (5–10) |
| L2 result fields written by the model | 13.67 (12–15) |
| end to end, non-trivial spec, model wrote code | 6.33 (6–7) |
| repair loops stopped early (L1 + L2) | 3.00 (2–4) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.17 (5.00–5.50) |
| end to end, requirement | 13.33 (13–14) |
| specs, requirement | 20.00 (20–20) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 5.67 (5–6) |
| unknown-name | 0.67 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | REQ-1#2 | second (`FormatMessageContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 3.00 (2–4) |

Not end to end in every repetition (6): REQ-1, REQ-4, REQ-5#2, REQ-6, REQ-6#2, REQ-6#3

## runs/2009 - video search/qwen-chain-v12-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 16.67 (16–17) |
| L1 accepted | 16.67 (16–17) |
| L1 chain (two components) | 3.33 (3–4) |
| L1 single (not split) | 12.33 (12–13) |
| L1 single-fallback | 0.33 (0–1) |
| L1 not decomposable (identity split → single) | 0.67 (0–1) |
| L2 components implemented | 13.67 (13–14) |
| L2 components total | 20.00 (19–21) |
| end to end | 10.33 (10–11) |
| end to end, chain | 1.67 (1–2) |
| end to end, single | 8.67 (8–9) |
| L1 attempts per split spec | 1.33 (1–2) |
| minutes | 5.79 (4.95–6.56) |
| weak specs (satisfied by copies and constants) | 5.00 (4–6) |
| end to end, non-trivial spec | 5.33 (5–6) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 3.67 (3–4) |
| L2 implemented with the model | 10.00 (9–11) |
| L2 result fields written by the harness | 6.00 (5–7) |
| L2 result fields written by the model | 11.67 (10–13) |
| end to end, non-trivial spec, model wrote code | 5.00 (5–5) |
| repair loops stopped early (L1 + L2) | 2.00 (1–3) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 10.33 (10–11) |
| specs, requirement | 16.67 (16–17) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 4.33 (4–5) |
| unknown-field | 1.00 (0–2) |
| syntax | 0.33 (0–1) |
| unknown-name | 0.33 (0–1) |
| type-error | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | REQ-5 | second (`ShowResultsContract`) | po3 | — |
| rep2 | REQ-5 | second (`ShowResultsContract`) | type-error | — |
| rep2 | REQ-1#2 | second (`ShowResultsContract`) | unknown-field | — |
| rep3 | REQ-5 | second (`ShowResultsContract`) | po3 | — |
| rep3 | REQ-1#2 | second (`ShowResultsContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 2.33 (2–3) |
| visibility | 0.67 (0–2) |
| single-step spec (not split now) | 0.33 (0–1) |

Not end to end in every repetition (3): REQ-1#2, REQ-4, REQ-5

## runs/2009 - video search/qwen-chain-v5

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 20.00 (20–20) |
| L1 accepted | 19.67 (19–20) |
| L1 chain (two components) | 3.00 (3–3) |
| L1 single (not split) | 16.00 (16–16) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 0.67 (0–1) |
| L2 components implemented | 15.33 (15–16) |
| L2 components total | 22.67 (22–23) |
| end to end | 12.33 (12–13) |
| end to end, chain | 2.67 (2–3) |
| end to end, single | 9.67 (9–10) |
| L1 attempts per split spec | 1.33 (1–2) |
| minutes | 6.70 (6.32–7.16) |
| weak specs (satisfied by copies and constants) | 6.00 (6–6) |
| end to end, non-trivial spec | 6.33 (6–7) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 5.00 (5–5) |
| L2 implemented with the model | 10.33 (10–11) |
| L2 result fields written by the harness | 8.67 (8–10) |
| L2 result fields written by the model | 12.33 (11–14) |
| end to end, non-trivial spec, model wrote code | 5.33 (5–6) |
| repair loops stopped early (L1 + L2) | 4.00 (3–5) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 12.33 (12–13) |
| specs, requirement | 20.00 (20–20) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 7.33 (7–8) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | REQ-1#2 | second (`FormatMessageContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 3.00 (3–3) |

Not end to end in every repetition (7): REQ-1, REQ-3, REQ-4, REQ-5#2, REQ-6, REQ-6#2, REQ-6#3

## runs/2009 - video search/qwen-chain-v5-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 20.00 (20–20) |
| L1 accepted | 20.00 (20–20) |
| L1 chain (two components) | 3.33 (3–4) |
| L1 single (not split) | 16.00 (16–16) |
| L1 single-fallback | 0.33 (0–1) |
| L1 not decomposable (identity split → single) | 0.33 (0–1) |
| L2 components implemented | 15.00 (14–16) |
| L2 components total | 23.33 (23–24) |
| end to end | 11.67 (11–12) |
| end to end, chain | 2.33 (2–3) |
| end to end, single | 9.33 (9–10) |
| L1 attempts per split spec | 1.61 (1.25–2.25) |
| minutes | 7.35 (5.95–8.91) |
| weak specs (satisfied by copies and constants) | 6.00 (6–6) |
| end to end, non-trivial spec | 5.67 (5–6) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 5.33 (5–6) |
| L2 implemented with the model | 9.67 (9–10) |
| L2 result fields written by the harness | 9.00 (8–11) |
| L2 result fields written by the model | 11.00 (10–12) |
| end to end, non-trivial spec, model wrote code | 4.67 (4–5) |
| repair loops stopped early (L1 + L2) | 5.00 (4–6) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 11.67 (11–12) |
| specs, requirement | 20.00 (20–20) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 7.67 (7–8) |
| unknown-name | 0.33 (0–1) |
| unknown-field | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | REQ-5 | second (`ShowResultsContract`) | po3 | — |
| rep2 | REQ-5 | second (`ShowResultsContract`) | po3 | — |
| rep3 | REQ-5 | second (`ShowResultsContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 3.33 (3–4) |

Not end to end in every repetition (8): REQ-1, REQ-3, REQ-4, REQ-5, REQ-5#2, REQ-6, REQ-6#2, REQ-6#3
