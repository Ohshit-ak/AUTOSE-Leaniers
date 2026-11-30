## runs/2009 - video search/qwen-chain-v5-weak2-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 17.00 (17–17) |
| L1 accepted | 17.00 (17–17) |
| L1 chain (two components) | 3.67 (3–4) |
| L1 single (not split) | 13.00 (13–13) |
| L1 single-fallback | 0.33 (0–1) |
| L1 not decomposable (identity split → single) | 0.00 (0–0) |
| L2 components implemented | 12.00 (11–14) |
| L2 components total | 20.67 (20–21) |
| end to end | 8.33 (7–10) |
| end to end, chain | 1.00 (0–2) |
| end to end, single | 7.33 (7–8) |
| L1 attempts per split spec | 1.33 (1–2) |
| minutes | 4.29 (4.15–4.47) |
| weak specs (satisfied by copies and constants) | 5.00 (5–5) |
| end to end, non-trivial or copy-ok spec (headline) | 4.67 (4–6) |
| end to end, verified against a weak spec | 3.67 (3–4) |
| end to end, non-trivial spec | 4.67 (4–6) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 7.67 (7–8) |
| L2 implemented with the model | 4.33 (3–6) |
| L2 result fields written by the harness | 8.33 (8–9) |
| L2 result fields written by the model | 5.33 (3–8) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 2.67 (2–4) |
| end to end, verified against a weak spec, model wrote code | 1.67 (1–2) |
| end to end, non-trivial spec, model wrote code | 2.67 (2–4) |
| repair loops stopped early (L1 + L2) | 4.00 (3–5) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 8.33 (7–10) |
| specs, requirement | 17.00 (17–17) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 7.67 (7–8) |
| unknown-field | 1.00 (0–2) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | REQ-5 | second (`ShowResultsContract`) | po3 | — |
| rep1 | REQ-1#2 | second (`FormatMessageContract`) | po3 | — |
| rep2 | REQ-5 | second (`ShowResultsContract`) | po3 | — |
| rep2 | REQ-1#2 | second (`FormatMessageContract`) | po3 | — |
| rep2 | REQ-7#2 | second (`ShowResultsContract`) | unknown-field | — |
| rep2 | REQ-7#3 | second (`ShowResultsContract`) | po3 | — |
| rep3 | REQ-5 | second (`ShowResultsContract`) | po3 | — |
| rep3 | REQ-7#3 | second (`ShowResultsContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 3.67 (3–4) |

Not end to end in every repetition (6): REQ-1#2, REQ-1#3, REQ-2#3, REQ-4, REQ-5, REQ-6#3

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
| end to end, non-trivial or copy-ok spec (headline) | 5.67 (5–6) |
| end to end, verified against a weak spec | 6.00 (6–6) |
| end to end, non-trivial spec | 5.67 (5–6) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 5.33 (5–6) |
| L2 implemented with the model | 9.67 (9–10) |
| L2 result fields written by the harness | 9.00 (8–11) |
| L2 result fields written by the model | 11.00 (10–12) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 4.67 (4–5) |
| end to end, verified against a weak spec, model wrote code | 5.00 (5–5) |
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
| unknown-field | 0.33 (0–1) |
| unknown-name | 0.33 (0–1) |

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
