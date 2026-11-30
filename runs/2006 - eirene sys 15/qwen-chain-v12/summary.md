## runs/2006 - eirene sys 15/qwen-chain-v12

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 54.00 (53–55) |
| L1 accepted | 52.67 (52–53) |
| L1 chain (two components) | 1.67 (1–2) |
| L1 single (not split) | 47.33 (46–48) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 3.67 (3–5) |
| L2 components implemented | 45.67 (41–48) |
| L2 components total | 54.33 (53–55) |
| end to end | 44.33 (40–47) |
| end to end, chain | 1.00 (0–2) |
| end to end, single | 43.33 (39–47) |
| L1 attempts per split spec | 2.58 (1.00–4.00) |
| minutes | 13.46 (10.92–15.18) |
| weak specs (satisfied by copies and constants) | 20.67 (20–22) |
| end to end, non-trivial spec | 24.33 (22–27) |
| weak specs that only pass data through (copy-ok) | 0.67 (0–1) |
| end to end, copy-ok spec | 0.67 (0–1) |
| L2 implemented by the harness skeleton alone | 32.33 (30–34) |
| L2 implemented with the model | 13.33 (11–15) |
| L2 result fields written by the harness | 47.00 (44–50) |
| L2 result fields written by the model | 20.00 (14–23) |
| end to end, non-trivial spec, model wrote code | 7.67 (6–10) |
| repair loops stopped early (L1 + L2) | 4.67 (3–7) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 44.33 (40–47) |
| specs, requirement | 54.00 (53–55) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| syntax | 0.33 (0–1) |
| unrealizable | 0.33 (0–1) |
| unknown-field | 0.33 (0–1) |
| visibility | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 7.00 (5–10) |
| type-error | 1.00 (0–3) |
| syntax | 0.33 (0–1) |
| unknown-field | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep3 | 5.5.24/S1 | second (`FinalizeStatusContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| single-step spec (not split now) | 1.00 (0–2) |
| real decomposition | 0.67 (0–2) |

Not end to end in every repetition (0): none

## runs/2006 - eirene sys 15/qwen-chain-v12-on-v11

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 58.00 (58–58) |
| L1 accepted | 54.67 (54–55) |
| L1 chain (two components) | 3.33 (3–4) |
| L1 single (not split) | 47.00 (47–47) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 4.33 (3–5) |
| L2 components implemented | 48.67 (47–50) |
| L2 components total | 58.00 (58–58) |
| end to end | 45.33 (43–47) |
| end to end, chain | 3.33 (3–4) |
| end to end, single | 42.00 (39–44) |
| L1 attempts per split spec | 2.90 (2.83–3.00) |
| minutes | 13.44 (12.29–15.31) |
| weak specs (satisfied by copies and constants) | 25.00 (25–25) |
| end to end, non-trivial spec | 24.00 (22–25) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 37.00 (37–37) |
| L2 implemented with the model | 11.67 (10–13) |
| L2 result fields written by the harness | 54.33 (53–56) |
| L2 result fields written by the model | 16.33 (13–18) |
| end to end, non-trivial spec, model wrote code | 7.33 (6–8) |
| repair loops stopped early (L1 + L2) | 4.33 (4–5) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 45.33 (43–47) |
| specs, requirement | 58.00 (58–58) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| visibility | 2.00 (2–2) |
| po2 | 0.67 (0–1) |
| unknown-field | 0.67 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 7.33 (6–9) |
| syntax | 1.00 (1–1) |
| unknown-field | 0.67 (0–1) |
| type-error | 0.33 (0–1) |

### Specs with exactly one of two components implemented

none

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 3.33 (3–4) |

Not end to end in every repetition (11): 10.5.1/S1, 13.5.8/S1, 3.7.3/S1, 4.5.36/S1, 4.5.9/S1, 5.4.9/S1, 5.6.1/S1, 5.6.3/S1, 8.2.3/S1, 9.2.1/S1, 9.2.6/S1

## runs/2006 - eirene sys 15/qwen-chain-v12-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 54.00 (53–55) |
| L1 accepted | 54.00 (53–55) |
| L1 chain (two components) | 1.67 (1–3) |
| L1 single (not split) | 47.33 (46–48) |
| L1 single-fallback | 1.67 (0–3) |
| L1 not decomposable (identity split → single) | 3.33 (2–5) |
| L2 components implemented | 47.00 (42–50) |
| L2 components total | 55.67 (55–56) |
| end to end | 45.33 (41–49) |
| end to end, chain | 1.67 (1–3) |
| end to end, single | 43.67 (40–48) |
| L1 attempts per split spec | 2.83 (1.00–4.00) |
| minutes | 15.03 (12.00–17.69) |
| weak specs (satisfied by copies and constants) | 20.67 (20–22) |
| end to end, non-trivial spec | 24.67 (21–29) |
| weak specs that only pass data through (copy-ok) | 0.67 (0–1) |
| end to end, copy-ok spec | 0.67 (0–1) |
| L2 implemented by the harness skeleton alone | 32.67 (30–35) |
| L2 implemented with the model | 14.33 (12–17) |
| L2 result fields written by the harness | 48.67 (45–52) |
| L2 result fields written by the model | 22.33 (18–26) |
| end to end, non-trivial spec, model wrote code | 8.00 (5–12) |
| repair loops stopped early (L1 + L2) | 4.00 (3–6) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 45.33 (41–49) |
| specs, requirement | 54.00 (53–55) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 0.67 (0–1) |
| visibility (fell back to single) | 0.33 (0–1) |
| unknown-field (fell back to single) | 0.33 (0–1) |
| syntax (fell back to single) | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 6.67 (5–9) |
| type-error | 1.33 (0–4) |
| syntax | 0.33 (0–1) |
| unknown-field | 0.33 (0–1) |

### Specs with exactly one of two components implemented

none

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 0.67 (0–1) |
| single-step spec (not split now) | 0.67 (0–1) |
| visibility | 0.33 (0–1) |

Not end to end in every repetition (1): 5.6.1/S1

## runs/2006 - eirene sys 15/qwen-chain-v5

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 58.00 (58–58) |
| L1 accepted | 54.67 (54–55) |
| L1 chain (two components) | 4.00 (4–4) |
| L1 single (not split) | 47.00 (47–47) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 3.67 (3–4) |
| L2 components implemented | 49.33 (48–50) |
| L2 components total | 58.67 (58–59) |
| end to end | 45.33 (44–46) |
| end to end, chain | 3.67 (3–4) |
| end to end, single | 41.67 (40–43) |
| L1 attempts per split spec | 2.94 (2.57–3.25) |
| minutes | 11.30 (11.01–11.47) |
| weak specs (satisfied by copies and constants) | 25.00 (25–25) |
| end to end, non-trivial spec | 24.00 (23–25) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 37.33 (37–38) |
| L2 implemented with the model | 12.00 (10–13) |
| L2 result fields written by the harness | 55.67 (55–56) |
| L2 result fields written by the model | 16.33 (13–18) |
| end to end, non-trivial spec, model wrote code | 7.00 (6–8) |
| repair loops stopped early (L1 + L2) | 4.67 (4–6) |
| L1 chain with a repaired second `pre` | 0.33 (0–1) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 45.33 (44–46) |
| specs, requirement | 58.00 (58–58) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| visibility | 2.00 (2–2) |
| po2 | 0.67 (0–1) |
| unknown-field | 0.67 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 6.67 (6–8) |
| unknown-field | 1.33 (0–2) |
| syntax | 1.00 (0–2) |
| type-error | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep3 | 7.3.3/S1 | second (`ShowMessageContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 4.00 (4–4) |

Not end to end in every repetition (11): 10.5.1/S1, 13.5.8/S1, 3.7.3/S1, 4.5.36/S1, 4.5.9/S1, 5.4.9/S1, 5.6.1/S1, 5.6.3/S1, 8.2.3/S1, 9.2.1/S1, 9.2.6/S1

## runs/2006 - eirene sys 15/qwen-chain-v5-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 58.00 (58–58) |
| L1 accepted | 58.00 (58–58) |
| L1 chain (two components) | 3.67 (3–4) |
| L1 single (not split) | 47.00 (47–47) |
| L1 single-fallback | 2.67 (2–3) |
| L1 not decomposable (identity split → single) | 4.67 (4–5) |
| L2 components implemented | 52.00 (51–53) |
| L2 components total | 61.67 (61–62) |
| end to end | 48.33 (48–49) |
| end to end, chain | 3.67 (3–4) |
| end to end, single | 44.67 (44–45) |
| L1 attempts per split spec | 2.85 (2.71–3.00) |
| minutes | 11.76 (11.43–12.01) |
| weak specs (satisfied by copies and constants) | 25.00 (25–25) |
| end to end, non-trivial spec | 24.33 (24–25) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 37.33 (37–38) |
| L2 implemented with the model | 14.67 (14–15) |
| L2 result fields written by the harness | 57.00 (57–57) |
| L2 result fields written by the model | 23.33 (21–25) |
| end to end, non-trivial spec, model wrote code | 7.33 (7–8) |
| repair loops stopped early (L1 + L2) | 3.33 (2–4) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 48.33 (48–49) |
| specs, requirement | 58.00 (58–58) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| visibility (fell back to single) | 2.00 (2–2) |
| unknown-field (fell back to single) | 0.67 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 8.33 (7–9) |
| syntax | 0.67 (0–1) |
| type-error | 0.33 (0–1) |
| unknown-field | 0.33 (0–1) |

### Specs with exactly one of two components implemented

none

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 3.67 (3–4) |

Not end to end in every repetition (9): 10.5.1/S1, 13.5.8/S1, 4.5.36/S1, 4.5.9/S1, 5.4.9/S1, 5.6.1/S1, 5.6.3/S1, 9.2.1/S1, 9.2.6/S1
