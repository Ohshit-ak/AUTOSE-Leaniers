## runs/1999 - tcs/qwen-chain-v12

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 47.67 (44–50) |
| L1 accepted | 45.00 (42–48) |
| L1 chain (two components) | 1.67 (0–4) |
| L1 single (not split) | 40.67 (39–44) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 2.67 (0–6) |
| L2 components implemented | 38.00 (34–45) |
| L2 components total | 46.33 (42–52) |
| end to end | 36.33 (34–41) |
| end to end, chain | 0.67 (0–2) |
| end to end, single | 35.67 (34–39) |
| L1 attempts per split spec | 4.03 (3.17–4.67) |
| minutes | 16.30 (13.88–19.36) |
| weak specs (satisfied by copies and constants) | 14.00 (10–19) |
| end to end, non-trivial spec | 24.33 (22–26) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 21.67 (18–25) |
| L2 implemented with the model | 16.33 (13–20) |
| L2 result fields written by the harness | 82.00 (71–91) |
| L2 result fields written by the model | 33.00 (25–42) |
| end to end, non-trivial spec, model wrote code | 9.33 (8–10) |
| repair loops stopped early (L1 + L2) | 5.00 (2–9) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) (in 2 of 3 repetitions) |
| end to end, requirement | 36.33 (34–41) |
| specs, requirement | 47.67 (44–50) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| unknown-field | 1.00 (1–1) |
| po2 | 1.00 (1–1) |
| type-error | 0.67 (0–2) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 7.00 (6–8) |
| unknown-name | 0.67 (0–2) |
| syntax | 0.33 (0–1) |
| type-error | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | 3.2.2.1.1/S1 | second (`ExecuteCommandContract`) | po3 | — |
| rep2 | 3.4.7/S1 | second (`FinalizeTransferContract`) | po3 | — |
| rep3 | 3.2.2.1.1.1/S1 | second (`FinalizeOutputContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| single-step spec (not split now) | 1.00 (0–2) |
| visibility | 0.67 (0–2) |

Not end to end in every repetition (2): 1.2.2/S4, 3.3/S2

## runs/1999 - tcs/qwen-chain-v12-on-v11

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 46.00 (46–46) |
| L1 accepted | 42.00 (41–43) |
| L1 chain (two components) | 0.33 (0–1) |
| L1 single (not split) | 37.00 (37–37) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 4.67 (4–6) |
| L2 components implemented | 34.33 (34–35) |
| L2 components total | 42.33 (41–43) |
| end to end | 34.00 (34–34) |
| end to end, chain | 0.33 (0–1) |
| end to end, single | 33.67 (33–34) |
| L1 attempts per split spec | 4.53 (3.80–5.00) |
| minutes | 16.26 (14.87–18.22) |
| weak specs (satisfied by copies and constants) | 15.00 (15–15) |
| end to end, non-trivial spec | 19.00 (19–19) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 19.33 (19–20) |
| L2 implemented with the model | 15.00 (15–15) |
| L2 result fields written by the harness | 82.67 (80–87) |
| L2 result fields written by the model | 40.33 (40–41) |
| end to end, non-trivial spec, model wrote code | 8.00 (8–8) |
| repair loops stopped early (L1 + L2) | 5.33 (5–6) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (in 1 of 3 repetitions) |
| end to end, requirement | 34.00 (34–34) |
| specs, requirement | 46.00 (46–46) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 3.67 (3–4) |
| syntax | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 7.33 (7–8) |
| unknown-name | 0.67 (0–1) |

### Specs with exactly one of two components implemented

none

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 0.33 (0–1) |

Not end to end in every repetition (10): 3.1.1/S2, 3.11.3/S1, 3.14/S3, 3.2.2.1/S1, 3.2.2.2.1/S1, 3.2.2.2/S1, 3.2.3.2/S1, 3.2.5/S5, 3.3.1.6/S2, 3.8.1/S1

## runs/1999 - tcs/qwen-chain-v12-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 47.67 (44–50) |
| L1 accepted | 47.67 (44–50) |
| L1 chain (two components) | 1.00 (1–1) |
| L1 single (not split) | 40.67 (39–44) |
| L1 single-fallback | 3.00 (2–4) |
| L1 not decomposable (identity split → single) | 3.00 (1–6) |
| L2 components implemented | 40.00 (37–44) |
| L2 components total | 48.67 (45–51) |
| end to end | 39.00 (36–43) |
| end to end, chain | 0.67 (0–1) |
| end to end, single | 38.33 (35–43) |
| L1 attempts per split spec | 3.74 (3.67–3.80) |
| minutes | 15.59 (13.40–18.86) |
| weak specs (satisfied by copies and constants) | 14.00 (10–19) |
| end to end, non-trivial spec | 26.00 (24–29) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 21.33 (19–23) |
| L2 implemented with the model | 18.67 (14–22) |
| L2 result fields written by the harness | 82.00 (77–91) |
| L2 result fields written by the model | 39.33 (26–52) |
| end to end, non-trivial spec, model wrote code | 10.00 (8–12) |
| repair loops stopped early (L1 + L2) | 3.67 (0–8) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.33 (5.00–6.00) |
| end to end, requirement | 39.00 (36–43) |
| specs, requirement | 47.67 (44–50) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 1.00 (0–3) |
| type-error (fell back to single) | 1.00 (0–2) |
| unknown-field (fell back to single) | 1.00 (1–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 7.00 (6–8) |
| unknown-name | 1.00 (0–2) |
| syntax | 0.67 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | 3.2.1/S6 | first (`ComputeMidContract`) | syntax | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| visibility | 0.67 (0–1) |
| real decomposition | 0.33 (0–1) |

Not end to end in every repetition (1): 1.2.2/S4

## runs/1999 - tcs/qwen-chain-v5

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 46.00 (46–46) |
| L1 accepted | 42.67 (42–43) |
| L1 chain (two components) | 0.67 (0–1) |
| L1 single (not split) | 37.00 (37–37) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 5.00 (4–6) |
| L2 components implemented | 34.67 (33–36) |
| L2 components total | 43.33 (43–44) |
| end to end | 34.00 (32–35) |
| end to end, chain | 0.33 (0–1) |
| end to end, single | 33.67 (32–35) |
| L1 attempts per split spec | 4.17 (3.50–5.00) |
| minutes | 15.97 (14.68–16.67) |
| weak specs (satisfied by copies and constants) | 15.00 (15–15) |
| end to end, non-trivial spec | 19.00 (17–20) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 19.67 (19–20) |
| L2 implemented with the model | 15.00 (13–16) |
| L2 result fields written by the harness | 83.00 (81–85) |
| L2 result fields written by the model | 41.33 (37–44) |
| end to end, non-trivial spec, model wrote code | 8.00 (6–9) |
| repair loops stopped early (L1 + L2) | 5.33 (4–6) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) (in 2 of 3 repetitions) |
| end to end, requirement | 34.00 (32–35) |
| specs, requirement | 46.00 (46–46) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 2.67 (2–4) |
| syntax | 0.67 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 8.00 (7–10) |
| unknown-name | 0.67 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 3.2.1/S6 | second (`GenerateOutputContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 0.67 (0–1) |

Not end to end in every repetition (10): 3.1.1/S2, 3.11.3/S1, 3.14/S3, 3.2.2.1/S1, 3.2.2.2.1/S1, 3.2.2.2/S1, 3.2.3.1/S4, 3.2.3.2/S1, 3.3.1.6/S2, 3.8.1/S1

## runs/1999 - tcs/qwen-chain-v5-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 46.00 (46–46) |
| L1 accepted | 46.00 (46–46) |
| L1 chain (two components) | 0.67 (0–1) |
| L1 single (not split) | 37.00 (37–37) |
| L1 single-fallback | 3.00 (2–4) |
| L1 not decomposable (identity split → single) | 5.33 (5–6) |
| L2 components implemented | 36.67 (36–37) |
| L2 components total | 46.67 (46–47) |
| end to end | 36.33 (36–37) |
| end to end, chain | 0.33 (0–1) |
| end to end, single | 36.00 (35–37) |
| L1 attempts per split spec | 4.33 (4.00–4.75) |
| minutes | 16.48 (15.37–18.32) |
| weak specs (satisfied by copies and constants) | 15.00 (15–15) |
| end to end, non-trivial spec | 21.33 (21–22) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 19.33 (19–20) |
| L2 implemented with the model | 17.33 (17–18) |
| L2 result fields written by the harness | 87.00 (84–93) |
| L2 result fields written by the model | 46.00 (44–48) |
| end to end, non-trivial spec, model wrote code | 10.33 (10–11) |
| repair loops stopped early (L1 + L2) | 4.33 (3–6) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.50 (5.00–6.00) (in 2 of 3 repetitions) |
| end to end, requirement | 36.33 (36–37) |
| specs, requirement | 46.00 (46–46) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 2.33 (1–4) |
| type-error (fell back to single) | 0.33 (0–1) |
| syntax (fell back to single) | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 8.67 (8–9) |
| unknown-name | 1.00 (1–1) |
| syntax | 0.33 (0–1) |

### Specs with exactly one of two components implemented

none

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 0.67 (0–1) |

Not end to end in every repetition (7): 3.11.3/S1, 3.14/S3, 3.2.2.2.1/S1, 3.2.2.2/S1, 3.2.3.2/S1, 3.3.1.6/S2, 3.8.1/S1
