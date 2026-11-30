## runs/2005 - microcare/qwen-chain-v5-weak2

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 22.00 (22–22) |
| L1 accepted | 22.00 (22–22) |
| L1 chain (two components) | 0.67 (0–1) |
| L1 single (not split) | 18.00 (18–18) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 3.33 (3–4) |
| L2 components implemented | 15.00 (15–15) |
| L2 components total | 22.67 (22–23) |
| end to end | 14.33 (14–15) |
| end to end, chain | 0.67 (0–1) |
| end to end, single | 13.67 (13–15) |
| L1 attempts per split spec | 0.67 (0.00–1.00) |
| minutes | 6.71 (5.02–9.31) |
| weak specs (satisfied by copies and constants) | 8.00 (8–8) |
| end to end, non-trivial or copy-ok spec (headline) | 6.33 (6–7) |
| end to end, verified against a weak spec | 8.00 (8–8) |
| end to end, non-trivial spec | 6.33 (6–7) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 8.33 (8–9) |
| L2 implemented with the model | 6.67 (6–7) |
| L2 result fields written by the harness | 23.33 (23–24) |
| L2 result fields written by the model | 10.67 (10–11) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 4.33 (4–5) |
| end to end, verified against a weak spec, model wrote code | 2.00 (2–2) |
| end to end, non-trivial spec, model wrote code | 4.33 (4–5) |
| repair loops stopped early (L1 + L2) | 4.00 (3–5) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) (in 2 of 3 repetitions) |
| end to end, requirement | 14.33 (14–15) |
| specs, requirement | 22.00 (22–22) |

### L1 failures by class

none

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 5.33 (5–6) |
| syntax | 1.33 (1–2) |
| unknown-name | 0.67 (0–1) |
| unknown-field | 0.33 (0–1) |

### Specs with exactly one of two components implemented

none

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 0.67 (0–1) |

Not end to end in every repetition (7): 1./S2, 2.1.1/I13, 3./I5, Design Constraints/I1#9, Design Constraints/S19, Design Constraints/S2, iii/I5

## runs/2005 - microcare/qwen-chain-v5

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 24.00 (24–24) |
| L1 accepted | 23.33 (22–24) |
| L1 chain (two components) | 1.67 (1–2) |
| L1 single (not split) | 21.00 (21–21) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 0.67 (0–1) |
| L2 components implemented | 17.00 (16–18) |
| L2 components total | 25.00 (23–26) |
| end to end | 15.67 (15–16) |
| end to end, chain | 0.67 (0–1) |
| end to end, single | 15.00 (14–16) |
| L1 attempts per split spec | 3.50 (3.00–4.00) |
| minutes | 14.24 (10.81–20.61) |
| weak specs (satisfied by copies and constants) | 10.00 (10–10) |
| end to end, non-trivial or copy-ok spec (headline) | 7.67 (7–8) |
| end to end, verified against a weak spec | 8.00 (8–8) |
| end to end, non-trivial spec | 7.67 (7–8) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 10.67 (10–12) |
| L2 implemented with the model | 6.33 (5–8) |
| L2 result fields written by the harness | 27.33 (24–30) |
| L2 result fields written by the model | 7.33 (6–9) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 4.33 (3–5) |
| end to end, verified against a weak spec, model wrote code | 1.00 (1–1) |
| end to end, non-trivial spec, model wrote code | 4.33 (3–5) |
| repair loops stopped early (L1 + L2) | 2.67 (2–3) |
| L1 chain with a repaired second `pre` | 0.67 (0–1) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 15.67 (15–16) |
| specs, requirement | 24.00 (24–24) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 0.67 (0–2) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 7.33 (7–8) |
| unknown-name | 0.67 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | Design Constraints/S2#6 | second (`FinalizeContract`) | po3 | — |
| rep3 | Design Constraints/S2#6 | second (`DecideOutcomeContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 1.67 (1–2) |

Not end to end in every repetition (7): 1./S2, 2.1.1/I11, 2.1.1/I9, 3./S2, Design Constraints/I17, Design Constraints/S2#6, Design Constraints/S5
