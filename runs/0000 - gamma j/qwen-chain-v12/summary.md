## runs/0000 - gamma j/qwen-chain-v12

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 57.00 (53–61) |
| L1 accepted | 54.33 (49–59) |
| L1 chain (two components) | 2.00 (1–3) |
| L1 single (not split) | 50.33 (47–52) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 2.00 (1–4) |
| L2 components implemented | 50.33 (44–54) |
| L2 components total | 56.33 (50–62) |
| end to end | 48.67 (43–52) |
| end to end, chain | 1.00 (0–2) |
| end to end, single | 47.67 (43–50) |
| L1 attempts per split spec | 3.33 (3.00–3.60) |
| minutes | 10.25 (7.64–12.45) |
| weak specs (satisfied by copies and constants) | 18.00 (16–19) |
| end to end, non-trivial spec | 31.67 (25–37) |
| weak specs that only pass data through (copy-ok) | 1.67 (1–2) |
| end to end, copy-ok spec | 1.67 (1–2) |
| L2 implemented by the harness skeleton alone | 36.33 (32–39) |
| L2 implemented with the model | 14.00 (12–15) |
| L2 result fields written by the harness | 55.33 (46–62) |
| L2 result fields written by the model | 18.33 (15–21) |
| end to end, non-trivial spec, model wrote code | 6.33 (3–9) |
| repair loops stopped early (L1 + L2) | 3.00 (2–4) |
| L1 chain with a repaired second `pre` | 0.33 (0–1) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, data_constraint | 17.00 (16–18) |
| specs, data_constraint | 17.00 (16–18) |
| end to end, requirement | 21.67 (19–24) |
| specs, requirement | 26.67 (25–28) |
| end to end, use_case | 10.00 (8–11) |
| specs, use_case | 13.33 (12–15) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 2.00 (1–4) |
| type-error | 0.67 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 5.00 (2–7) |
| type-error | 0.67 (0–1) |
| unknown-name | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | UC-administrator-login-administrator | second (`GenerateOutputContract`) | po3 | — |
| rep3 | UC-customer-register-customer | second (`CookieAssignmentContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| single-step spec (not split now) | 1.00 (0–2) |
| visibility | 0.67 (0–1) |
| real decomposition | 0.33 (0–1) |

Not end to end in every repetition (2): 5.3/R5, 5.5/R1

## runs/0000 - gamma j/qwen-chain-v12-on-v11

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 59.00 (59–59) |
| L1 accepted | 56.33 (56–57) |
| L1 chain (two components) | 4.00 (3–5) |
| L1 single (not split) | 50.00 (50–50) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 2.33 (2–3) |
| L2 components implemented | 51.67 (50–53) |
| L2 components total | 60.33 (59–62) |
| end to end | 49.00 (47–50) |
| end to end, chain | 2.00 (1–3) |
| end to end, single | 47.00 (46–48) |
| L1 attempts per split spec | 3.01 (2.86–3.17) |
| minutes | 16.42 (14.98–18.18) |
| weak specs (satisfied by copies and constants) | 18.00 (18–18) |
| end to end, non-trivial spec | 32.67 (32–33) |
| weak specs that only pass data through (copy-ok) | 2.00 (2–2) |
| end to end, copy-ok spec | 2.00 (2–2) |
| L2 implemented by the harness skeleton alone | 37.67 (37–38) |
| L2 implemented with the model | 14.00 (12–15) |
| L2 result fields written by the harness | 65.67 (64–69) |
| L2 result fields written by the model | 16.00 (14–17) |
| end to end, non-trivial spec, model wrote code | 7.67 (7–8) |
| repair loops stopped early (L1 + L2) | 5.67 (4–7) |
| L1 chain with a repaired second `pre` | 1.00 (1–1) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, data_constraint | 17.00 (17–17) |
| specs, data_constraint | 17.00 (17–17) |
| end to end, requirement | 23.67 (23–24) |
| specs, requirement | 30.00 (30–30) |
| end to end, use_case | 8.33 (7–9) |
| specs, use_case | 12.00 (12–12) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 2.67 (2–3) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 8.33 (7–11) |
| type-error | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | UC-customer-login-customer | second (`CookieAssignmentContract`) | po3 | — |
| rep2 | UC-administrator-add-user | second (`ApplyRoleAndPrivilegesContract`) | type-error | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 4.00 (3–5) |

Not end to end in every repetition (9): 3.1.3/S1, 3.1.3/S2, 3.4.3/S2, 5.3/R1, 5.3/R5, 5.5/R1, UC-customer-edit-customer-details, UC-sales-person-login-sales-person, UC-sales-person-remove-product

## runs/0000 - gamma j/qwen-chain-v12-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 57.00 (53–61) |
| L1 accepted | 57.00 (53–61) |
| L1 chain (two components) | 1.00 (1–1) |
| L1 single (not split) | 50.33 (47–52) |
| L1 single-fallback | 2.33 (2–3) |
| L1 not decomposable (identity split → single) | 3.33 (2–5) |
| L2 components implemented | 51.67 (46–55) |
| L2 components total | 58.00 (54–62) |
| end to end | 50.67 (45–54) |
| end to end, chain | 0.33 (0–1) |
| end to end, single | 50.33 (45–54) |
| L1 attempts per split spec | 3.75 (3.33–4.25) |
| minutes | 11.38 (8.30–13.04) |
| weak specs (satisfied by copies and constants) | 18.00 (16–19) |
| end to end, non-trivial spec | 33.33 (27–39) |
| weak specs that only pass data through (copy-ok) | 1.67 (1–2) |
| end to end, copy-ok spec | 1.67 (1–2) |
| L2 implemented by the harness skeleton alone | 35.67 (32–38) |
| L2 implemented with the model | 16.00 (14–18) |
| L2 result fields written by the harness | 56.00 (48–61) |
| L2 result fields written by the model | 20.33 (17–23) |
| end to end, non-trivial spec, model wrote code | 8.00 (5–11) |
| repair loops stopped early (L1 + L2) | 1.67 (1–3) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, data_constraint | 17.00 (16–18) |
| specs, data_constraint | 17.00 (16–18) |
| end to end, requirement | 23.00 (21–25) |
| specs, requirement | 26.67 (25–28) |
| end to end, use_case | 10.67 (8–13) |
| specs, use_case | 13.33 (12–15) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 2.00 (2–2) |
| unknown-field (fell back to single) | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 5.33 (3–8) |
| type-error | 1.00 (0–2) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | UC-customer-register-customer | second (`CookieContract`) | type-error | — |
| rep3 | UC-customer-register-customer | second (`FinalizeRegistrationContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| visibility | 0.67 (0–1) |
| real decomposition | 0.33 (0–1) |

Not end to end in every repetition (2): 5.3/R5, 5.5/R1

## runs/0000 - gamma j/qwen-chain-v5

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 59.00 (59–59) |
| L1 accepted | 58.00 (57–59) |
| L1 chain (two components) | 3.67 (1–6) |
| L1 single (not split) | 50.00 (50–50) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 4.33 (3–7) |
| L2 components implemented | 52.00 (51–53) |
| L2 components total | 61.67 (59–65) |
| end to end | 49.33 (48–51) |
| end to end, chain | 2.00 (1–3) |
| end to end, single | 47.33 (46–50) |
| L1 attempts per split spec | 2.72 (2.17–3.00) |
| minutes | 15.13 (13.18–16.41) |
| weak specs (satisfied by copies and constants) | 18.00 (18–18) |
| end to end, non-trivial spec | 33.33 (33–34) |
| weak specs that only pass data through (copy-ok) | 2.00 (2–2) |
| end to end, copy-ok spec | 2.00 (2–2) |
| L2 implemented by the harness skeleton alone | 38.00 (38–38) |
| L2 implemented with the model | 14.00 (13–15) |
| L2 result fields written by the harness | 64.00 (60–68) |
| L2 result fields written by the model | 18.33 (17–19) |
| end to end, non-trivial spec, model wrote code | 8.33 (8–9) |
| repair loops stopped early (L1 + L2) | 6.33 (4–8) |
| L1 chain with a repaired second `pre` | 0.67 (0–1) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, data_constraint | 17.00 (17–17) |
| specs, data_constraint | 17.00 (17–17) |
| end to end, requirement | 23.33 (23–24) |
| specs, requirement | 30.00 (30–30) |
| end to end, use_case | 9.00 (8–10) |
| specs, use_case | 12.00 (12–12) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 1.00 (0–2) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 9.67 (7–12) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | UC-administrator-add-user | second (`ApplyRoleAndPrivilegesContract`) | po3 | — |
| rep3 | 5.5/R1 | first (`ComputeResultsContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 3.67 (1–6) |

Not end to end in every repetition (8): 3.1.3/S1, 3.1.3/S2, 3.4.3/S2, 5.3/R1, 5.3/R5, 5.5/R1, UC-customer-edit-customer-details, UC-sales-person-remove-product

## runs/0000 - gamma j/qwen-chain-v5-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 59.00 (59–59) |
| L1 accepted | 59.00 (59–59) |
| L1 chain (two components) | 3.00 (2–4) |
| L1 single (not split) | 50.00 (50–50) |
| L1 single-fallback | 2.00 (1–3) |
| L1 not decomposable (identity split → single) | 4.00 (4–4) |
| L2 components implemented | 51.33 (50–53) |
| L2 components total | 62.00 (61–63) |
| end to end | 49.67 (49–50) |
| end to end, chain | 1.33 (1–2) |
| end to end, single | 48.33 (48–49) |
| L1 attempts per split spec | 2.73 (2.00–3.20) |
| minutes | 14.71 (13.06–15.88) |
| weak specs (satisfied by copies and constants) | 18.00 (18–18) |
| end to end, non-trivial spec | 33.00 (33–33) |
| weak specs that only pass data through (copy-ok) | 2.00 (2–2) |
| end to end, copy-ok spec | 2.00 (2–2) |
| L2 implemented by the harness skeleton alone | 37.67 (37–38) |
| L2 implemented with the model | 13.67 (12–16) |
| L2 result fields written by the harness | 61.00 (60–63) |
| L2 result fields written by the model | 17.67 (16–20) |
| end to end, non-trivial spec, model wrote code | 8.00 (8–8) |
| repair loops stopped early (L1 + L2) | 5.33 (4–7) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, data_constraint | 17.00 (17–17) |
| specs, data_constraint | 17.00 (17–17) |
| end to end, requirement | 23.67 (23–24) |
| specs, requirement | 30.00 (30–30) |
| end to end, use_case | 9.00 (9–9) |
| specs, use_case | 12.00 (12–12) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 2.00 (1–3) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 10.33 (10–11) |
| unknown-name | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep3 | 5.5/R1 | first (`ComputeResultsContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 3.00 (2–4) |

Not end to end in every repetition (9): 3.1.3/S1, 3.1.3/S2, 3.4.3/S2, 5.3/R1, 5.3/R5, 5.5/R1, UC-customer-edit-customer-details, UC-sales-person-login-sales-person, UC-sales-person-remove-product
