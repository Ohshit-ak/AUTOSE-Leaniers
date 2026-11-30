## runs/0000 - gamma j/qwen-chain-v5-weak2-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 59.00 (59–59) |
| L1 accepted | 59.00 (59–59) |
| L1 chain (two components) | 1.33 (1–2) |
| L1 single (not split) | 50.00 (50–50) |
| L1 single-fallback | 3.67 (3–5) |
| L1 not decomposable (identity split → single) | 4.00 (3–5) |
| L2 components implemented | 49.67 (49–50) |
| L2 components total | 60.33 (60–61) |
| end to end | 48.33 (47–49) |
| end to end, chain | 1.00 (1–1) |
| end to end, single | 47.33 (46–48) |
| L1 attempts per split spec | 3.95 (3.60–4.25) |
| minutes | 12.29 (11.72–12.88) |
| weak specs (satisfied by copies and constants) | 14.00 (14–14) |
| end to end, non-trivial or copy-ok spec (headline) | 36.33 (35–37) |
| end to end, verified against a weak spec | 12.00 (12–12) |
| end to end, non-trivial spec | 35.33 (34–36) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 34.33 (34–35) |
| L2 implemented with the model | 15.33 (14–16) |
| L2 result fields written by the harness | 57.00 (57–57) |
| L2 result fields written by the model | 19.33 (18–20) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 10.33 (9–11) |
| end to end, verified against a weak spec, model wrote code | 5.00 (5–5) |
| end to end, non-trivial spec, model wrote code | 10.33 (9–11) |
| repair loops stopped early (L1 + L2) | 3.00 (2–4) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.83 (5.50–6.00) |
| end to end, data_constraint | 16.00 (16–16) |
| specs, data_constraint | 16.00 (16–16) |
| end to end, requirement | 22.67 (22–23) |
| specs, requirement | 28.00 (28–28) |
| end to end, use_case | 9.67 (9–10) |
| specs, use_case | 15.00 (15–15) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 3.67 (3–5) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 10.00 (9–11) |
| type-error | 0.33 (0–1) |
| unknown-field | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep3 | 3.3.3/S1 | second (`UpdateCartContract`) | unknown-field | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 1.33 (1–2) |

Not end to end in every repetition (10): 1.4/S3, 3.1.3/S1, 3.1.3/S2, 5.3/R5, 5.5/R1, UC-administrator-logout-administrator, UC-customer-login-customer, UC-customer-register-customer, UC-sales-person-login-sales-person, UC-sales-person-remove-product

## runs/0000 - gamma j/qwen-chain-v5-weak2

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 59.00 (59–59) |
| L1 accepted | 57.00 (57–57) |
| L1 chain (two components) | 4.00 (3–5) |
| L1 single (not split) | 50.00 (50–50) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 3.00 (2–4) |
| L2 components implemented | 51.33 (51–52) |
| L2 components total | 61.00 (60–62) |
| end to end | 48.00 (47–49) |
| end to end, chain | 1.67 (1–2) |
| end to end, single | 46.33 (46–47) |
| L1 attempts per split spec | 2.77 (2.33–3.40) |
| minutes | 13.23 (12.48–13.78) |
| weak specs (satisfied by copies and constants) | 14.00 (14–14) |
| end to end, non-trivial or copy-ok spec (headline) | 36.00 (35–37) |
| end to end, verified against a weak spec | 12.00 (12–12) |
| end to end, non-trivial spec | 35.00 (34–36) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 35.00 (35–35) |
| L2 implemented with the model | 16.33 (16–17) |
| L2 result fields written by the harness | 58.67 (57–60) |
| L2 result fields written by the model | 21.00 (20–22) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 10.00 (9–11) |
| end to end, verified against a weak spec, model wrote code | 5.00 (5–5) |
| end to end, non-trivial spec, model wrote code | 10.00 (9–11) |
| repair loops stopped early (L1 + L2) | 4.67 (4–6) |
| L1 chain with a repaired second `pre` | 1.00 (0–2) |
| strength of chain architectures (of 6) | 5.26 (5.20–5.33) |
| end to end, data_constraint | 16.00 (16–16) |
| specs, data_constraint | 16.00 (16–16) |
| end to end, requirement | 22.00 (21–23) |
| specs, requirement | 28.00 (28–28) |
| end to end, use_case | 10.00 (10–10) |
| specs, use_case | 15.00 (15–15) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 2.00 (2–2) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 9.00 (7–11) |
| type-error | 0.33 (0–1) |
| unknown-field | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 3.3.3/S1 | second (`UpdateCartContract`) | po3 | — |
| rep2 | UC-sales-person-login-sales-person | second (`SessionManagementContract`) | po3 | — |
| rep3 | 3.3.3/S1 | second (`UpdateCartContract`) | unknown-field | — |
| rep3 | 5.5/R1 | first (`ComputeResultsContract`) | po3 | — |
| rep3 | UC-sales-person-login-sales-person | first (`AuthenticationContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 4.00 (3–5) |

Not end to end in every repetition (9): 1.4/S3, 3.1.3/S1, 3.1.3/S2, 5.3/R5, 5.5/R1, UC-customer-login-customer, UC-customer-register-customer, UC-sales-person-login-sales-person, UC-sales-person-remove-product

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
| end to end, non-trivial or copy-ok spec (headline) | 34.00 (34–34) |
| end to end, verified against a weak spec | 15.67 (15–16) |
| end to end, non-trivial spec | 33.00 (33–33) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 37.67 (37–38) |
| L2 implemented with the model | 13.67 (12–16) |
| L2 result fields written by the harness | 61.00 (60–63) |
| L2 result fields written by the model | 17.67 (16–20) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 8.00 (8–8) |
| end to end, verified against a weak spec, model wrote code | 5.00 (4–6) |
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
