## runs/2009 - video search/qwen-chain-v5-weak2g

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 17.00 (17–17) |
| L1 accepted | 16.00 (15–17) |
| L1 chain (two components) | 2.33 (2–3) |
| L1 single (not split) | 12.00 (12–12) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 1.67 (1–2) |
| L2 components implemented | 9.00 (8–10) |
| L2 components total | 18.33 (17–20) |
| end to end | 6.67 (6–7) |
| end to end, chain | 1.00 (1–1) |
| end to end, single | 5.67 (5–6) |
| L1 attempts per split spec | 2.11 (1.00–3.00) |
| minutes | 5.49 (4.93–5.81) |
| weak specs (satisfied by copies and constants) | 4.00 (4–4) |
| end to end, non-trivial or copy-ok spec (headline) | 2.67 (2–3) |
| end to end, verified against a weak spec | 4.00 (4–4) |
| end to end, non-trivial spec | 2.67 (2–3) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 3.00 (2–4) |
| L2 implemented with the model | 6.00 (5–7) |
| L2 result fields written by the harness | 5.33 (4–7) |
| L2 result fields written by the model | 7.00 (6–8) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 2.67 (2–3) |
| end to end, verified against a weak spec, model wrote code | 3.00 (3–3) |
| end to end, non-trivial spec, model wrote code | 2.67 (2–3) |
| repair loops stopped early (L1 + L2) | 4.00 (3–5) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 6.67 (6–7) |
| specs, requirement | 17.00 (17–17) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 1.00 (0–2) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 8.33 (8–9) |
| unknown-field | 1.00 (1–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | REQ-3#2 | second (`ShowResultsContract`) | po3 | — |
| rep2 | REQ-1#2 | second (`FormatMessageContract`) | po3 | — |
| rep2 | REQ-7#2 | second (`ShowResultsContract`) | unknown-field | — |
| rep3 | REQ-7#2 | second (`ShowResultsContract`) | unknown-field | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 2.33 (2–3) |

Not end to end in every repetition (8): REQ-1#2, REQ-1#3, REQ-2, REQ-3, REQ-4, REQ-6, REQ-6#3, REQ-7#3

## runs/2009 - video search/qwen-chain-v5-weak2

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 17.00 (17–17) |
| L1 accepted | 17.00 (17–17) |
| L1 chain (two components) | 4.00 (4–4) |
| L1 single (not split) | 13.00 (13–13) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 0.00 (0–0) |
| L2 components implemented | 13.67 (13–15) |
| L2 components total | 21.00 (21–21) |
| end to end | 9.67 (9–11) |
| end to end, chain | 2.33 (2–3) |
| end to end, single | 7.33 (7–8) |
| L1 attempts per split spec | 1.08 (1.00–1.25) |
| minutes | 4.36 (4.21–4.50) |
| weak specs (satisfied by copies and constants) | 5.00 (5–5) |
| end to end, non-trivial or copy-ok spec (headline) | 5.67 (5–7) |
| end to end, verified against a weak spec | 4.00 (4–4) |
| end to end, non-trivial spec | 5.67 (5–7) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 8.00 (8–8) |
| L2 implemented with the model | 5.67 (5–7) |
| L2 result fields written by the harness | 10.67 (10–11) |
| L2 result fields written by the model | 7.00 (6–9) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 3.67 (3–5) |
| end to end, verified against a weak spec, model wrote code | 2.00 (2–2) |
| end to end, non-trivial spec, model wrote code | 3.67 (3–5) |
| repair loops stopped early (L1 + L2) | 2.33 (2–3) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 9.67 (9–11) |
| specs, requirement | 17.00 (17–17) |

### L1 failures by class

none

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 7.33 (6–8) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | REQ-5 | second (`ShowResultsContract`) | po3 | — |
| rep2 | REQ-5 | second (`ShowResultsContract`) | po3 | — |
| rep2 | REQ-1#2 | second (`FormatMessageContract`) | po3 | — |
| rep3 | REQ-5 | second (`ShowResultsContract`) | po3 | — |
| rep3 | REQ-7#3 | second (`ShowResultsContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 4.00 (4–4) |

Not end to end in every repetition (6): REQ-1#3, REQ-2#3, REQ-3, REQ-4, REQ-5, REQ-6#3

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
| end to end, non-trivial or copy-ok spec (headline) | 6.33 (6–7) |
| end to end, verified against a weak spec | 6.00 (6–6) |
| end to end, non-trivial spec | 6.33 (6–7) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 5.00 (5–5) |
| L2 implemented with the model | 10.33 (10–11) |
| L2 result fields written by the harness | 8.67 (8–10) |
| L2 result fields written by the model | 12.33 (11–14) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 5.33 (5–6) |
| end to end, verified against a weak spec, model wrote code | 5.00 (5–5) |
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
