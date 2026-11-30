## runs/2007-eirene_fun_7-2/qwen-chain-v12

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 92.67 (89–97) |
| L1 accepted | 89.67 (87–93) |
| L1 chain (two components) | 1.67 (0–4) |
| L1 single (not split) | 80.33 (79–81) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 7.67 (7–8) |
| L2 components implemented | 76.00 (74–77) |
| L2 components total | 91.33 (88–97) |
| end to end | 74.33 (73–77) |
| end to end, chain | 1.33 (0–3) |
| end to end, single | 73.00 (70–77) |
| L1 attempts per split spec | 3.93 (3.12–4.67) |
| minutes | 26.05 (21.51–33.22) |
| weak specs (satisfied by copies and constants) | 34.33 (30–37) |
| end to end, non-trivial spec | 40.67 (39–43) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 48.67 (48–50) |
| L2 implemented with the model | 27.33 (26–29) |
| L2 result fields written by the harness | 111.00 (102–117) |
| L2 result fields written by the model | 42.00 (40–44) |
| end to end, non-trivial spec, model wrote code | 17.00 (16–19) |
| repair loops stopped early (L1 + L2) | 7.67 (5–13) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) (in 2 of 3 repetitions) |
| end to end, requirement | 74.33 (73–77) |
| specs, requirement | 92.67 (89–97) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 3.00 (2–4) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 13.33 (11–17) |
| unknown-field | 1.00 (0–2) |
| type-error | 0.67 (0–1) |
| unknown-name | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | 5.2.3.36 | second (`ApplyDeregistrationContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 1.33 (0–4) |
| single-step spec (not split now) | 0.33 (0–1) |

Not end to end in every repetition (1): 14.2.8

## runs/2007-eirene_fun_7-2/qwen-chain-v12-on-v11

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 92.00 (92–92) |
| L1 accepted | 91.33 (91–92) |
| L1 chain (two components) | 1.67 (1–2) |
| L1 single (not split) | 75.00 (75–75) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 14.67 (14–16) |
| L2 components implemented | 75.00 (74–76) |
| L2 components total | 93.00 (93–93) |
| end to end | 74.00 (73–75) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 74.00 (73–75) |
| L1 attempts per split spec | 3.22 (3.00–3.33) |
| minutes | 30.29 (28.18–31.95) |
| weak specs (satisfied by copies and constants) | 31.00 (31–31) |
| end to end, non-trivial spec | 45.00 (44–46) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 42.67 (42–43) |
| L2 implemented with the model | 32.33 (31–33) |
| L2 result fields written by the harness | 90.00 (90–90) |
| L2 result fields written by the model | 50.00 (47–52) |
| end to end, non-trivial spec, model wrote code | 20.00 (19–21) |
| repair loops stopped early (L1 + L2) | 5.33 (5–6) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 74.00 (73–75) |
| specs, requirement | 92.00 (92–92) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 0.33 (0–1) |
| syntax | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 17.00 (16–18) |
| unknown-field | 0.67 (0–1) |
| type-error | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | 5.2.3.32 | second (`FinalizeContract`) | po3 | — |
| rep3 | 4.1.2 | second (`FormatRadiosContract`) | po3 | — |
| rep3 | 5.2.3.32 | second (`FinalizeOutputContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 1.67 (1–2) |

Not end to end in every repetition (15): 12.2.1, 12.2.3, 13.1.6, 14.2.8, 2.3.12, 3.5.1, 4.1.2, 5.2.2.37, 5.2.2.61, 5.2.3.25ix, 5.2.3.40, 5.2.3.9, 7.2.2.2, 7.2.2.3, 7.2.3.9i

## runs/2007-eirene_fun_7-2/qwen-chain-v12-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 92.67 (89–97) |
| L1 accepted | 92.67 (89–97) |
| L1 chain (two components) | 2.00 (1–4) |
| L1 single (not split) | 80.33 (79–81) |
| L1 single-fallback | 2.67 (2–4) |
| L1 not decomposable (identity split → single) | 7.67 (7–8) |
| L2 components implemented | 78.00 (73–81) |
| L2 components total | 94.67 (90–101) |
| end to end | 76.00 (72–80) |
| end to end, chain | 1.33 (0–3) |
| end to end, single | 74.67 (72–79) |
| L1 attempts per split spec | 3.79 (3.38–4.00) |
| minutes | 25.40 (21.45–32.65) |
| weak specs (satisfied by copies and constants) | 34.33 (30–37) |
| end to end, non-trivial spec | 42.00 (41–43) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 49.33 (48–51) |
| L2 implemented with the model | 28.67 (25–32) |
| L2 result fields written by the harness | 113.33 (101–123) |
| L2 result fields written by the model | 45.00 (40–49) |
| end to end, non-trivial spec, model wrote code | 18.33 (18–19) |
| repair loops stopped early (L1 + L2) | 6.67 (4–10) |
| L1 chain with a repaired second `pre` | 0.33 (0–1) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 76.00 (72–80) |
| specs, requirement | 92.67 (89–97) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 2.67 (2–4) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 13.33 (10–17) |
| unknown-field | 1.33 (0–2) |
| type-error | 1.00 (0–2) |
| proof | 0.33 (0–1) |
| unknown-name | 0.33 (0–1) |
| syntax | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 5.2.2.61 | first (`ComputeCallContract`) | syntax | — |
| rep2 | 5.2.3.36 | second (`ApplyDeregistrationContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| single-step spec (not split now) | 1.67 (0–4) |
| real decomposition | 0.33 (0–1) |

Not end to end in every repetition (1): 14.2.8

## runs/2007-eirene_fun_7-2/qwen-chain-v5

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 92.00 (92–92) |
| L1 accepted | 91.33 (90–92) |
| L1 chain (two components) | 2.33 (1–3) |
| L1 single (not split) | 75.00 (75–75) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 14.00 (12–16) |
| L2 components implemented | 72.00 (71–74) |
| L2 components total | 93.67 (93–95) |
| end to end | 70.00 (68–72) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 70.00 (68–72) |
| L1 attempts per split spec | 2.64 (2.00–3.60) |
| minutes | 24.66 (24.34–25.03) |
| weak specs (satisfied by copies and constants) | 31.00 (31–31) |
| end to end, non-trivial spec | 41.00 (39–43) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 42.67 (42–43) |
| L2 implemented with the model | 29.33 (28–31) |
| L2 result fields written by the harness | 88.67 (85–92) |
| L2 result fields written by the model | 46.67 (46–48) |
| end to end, non-trivial spec, model wrote code | 17.00 (15–19) |
| repair loops stopped early (L1 + L2) | 10.33 (9–11) |
| L1 chain with a repaired second `pre` | 0.33 (0–1) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 70.00 (68–72) |
| specs, requirement | 92.00 (92–92) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| unknown-field | 0.33 (0–1) |
| po2 | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 20.33 (19–21) |
| unknown-field | 1.00 (1–1) |
| type-error | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 5.2.3.32 | second (`FinalizeContract`) | po3 | — |
| rep2 | 3.5.1 | first (`ComputeParticipantsContract`) | po3 | — |
| rep2 | 5.2.3.32 | second (`FinalizeContract`) | po3 | — |
| rep3 | 3.5.1 | first (`ComputeParticipantsContract`) | po3 | — |
| rep3 | 4.1.2 | second (`FormatOutputContract`) | po3 | — |
| rep3 | 5.2.3.32 | second (`FinalizeContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 2.33 (1–3) |

Not end to end in every repetition (19): 10.2.1, 12.2.1, 12.2.3, 13.1.6, 14.2.8, 2.3.12, 3.5.1, 5.2.2.37, 5.2.2.60, 5.2.2.61, 5.2.3.25ix, 5.2.3.26, 5.2.3.32, 5.2.3.40, 5.2.3.9, 5.2.4.4, 7.2.2.2, 7.2.2.3, 7.2.3.9i

## runs/2007-eirene_fun_7-2/qwen-chain-v5-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 92.00 (92–92) |
| L1 accepted | 92.00 (92–92) |
| L1 chain (two components) | 2.00 (1–3) |
| L1 single (not split) | 75.00 (75–75) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 15.00 (14–16) |
| L2 components implemented | 73.00 (72–74) |
| L2 components total | 94.00 (93–95) |
| end to end | 71.33 (70–73) |
| end to end, chain | 0.00 (0–0) |
| end to end, single | 71.33 (70–73) |
| L1 attempts per split spec | 2.28 (2.00–2.50) |
| minutes | 23.44 (22.00–25.59) |
| weak specs (satisfied by copies and constants) | 31.00 (31–31) |
| end to end, non-trivial spec | 42.33 (41–44) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 42.33 (42–43) |
| L2 implemented with the model | 30.67 (30–32) |
| L2 result fields written by the harness | 89.67 (88–92) |
| L2 result fields written by the model | 49.00 (46–53) |
| end to end, non-trivial spec, model wrote code | 18.33 (17–20) |
| repair loops stopped early (L1 + L2) | 10.33 (9–11) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 71.33 (70–73) |
| specs, requirement | 92.00 (92–92) |

### L1 failures by class

none

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 19.33 (17–21) |
| unknown-field | 1.00 (1–1) |
| type-error | 0.67 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 3.5.1 | first (`ComputeParticipantsContract`) | po3 | — |
| rep2 | 3.5.1 | first (`ComputeParticipantsContract`) | po3 | — |
| rep2 | 5.2.3.32 | second (`FinalizeContract`) | po3 | — |
| rep3 | 4.1.2 | second (`FormatOutputContract`) | po3 | — |
| rep3 | 5.2.3.32 | second (`FinalizeOutputContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 2.00 (1–3) |

Not end to end in every repetition (18): 10.2.1, 12.2.1, 12.2.3, 13.1.6, 14.2.8, 2.3.12, 3.5.1, 5.2.2.37, 5.2.2.60, 5.2.2.61, 5.2.3.25ix, 5.2.3.26, 5.2.3.40, 5.2.3.9, 5.2.4.4, 7.2.2.2, 7.2.2.3, 7.2.3.9i
