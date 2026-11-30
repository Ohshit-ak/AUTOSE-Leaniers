## runs/0000 - gamma j/qwen-chain-v5-weak2g

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 58.00 (58–58) |
| L1 accepted | 55.67 (55–56) |
| L1 chain (two components) | 1.00 (0–2) |
| L1 single (not split) | 49.00 (49–49) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 5.67 (5–7) |
| L2 components implemented | 49.67 (49–50) |
| L2 components total | 55.67 (55–57) |
| end to end | 48.67 (48–49) |
| end to end, chain | 0.33 (0–1) |
| end to end, single | 48.33 (48–49) |
| L1 attempts per split spec | 4.50 (3.75–5.00) |
| minutes | 9.66 (9.34–10.26) |
| weak specs (satisfied by copies and constants) | 17.00 (17–17) |
| end to end, non-trivial or copy-ok spec (headline) | 31.67 (31–32) |
| end to end, verified against a weak spec | 17.00 (17–17) |
| end to end, non-trivial spec | 31.67 (31–32) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 35.00 (34–36) |
| L2 implemented with the model | 14.67 (14–15) |
| L2 result fields written by the harness | 59.00 (58–60) |
| L2 result fields written by the model | 19.33 (19–20) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 7.67 (7–8) |
| end to end, verified against a weak spec, model wrote code | 7.00 (7–7) |
| end to end, non-trivial spec, model wrote code | 7.67 (7–8) |
| repair loops stopped early (L1 + L2) | 1.00 (0–2) |
| L1 chain with a repaired second `pre` | 0.67 (0–1) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) (in 2 of 3 repetitions) |
| end to end, data_constraint | 17.00 (17–17) |
| specs, data_constraint | 17.00 (17–17) |
| end to end, requirement | 21.67 (21–22) |
| specs, requirement | 27.00 (27–27) |
| end to end, use_case | 10.00 (10–10) |
| specs, use_case | 14.00 (14–14) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 2.33 (2–3) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 6.00 (5–7) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 3.1.3/S2 | second (`MessageContract`) | po3 | — |
| rep1 | SI-1.2 | first (`CheckItemsContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 1.00 (0–2) |

Not end to end in every repetition (7): 3.4.3/S2, 5.3/R5, 5.5/R1, UC-administrator-logout-administrator, UC-administrator-remove-user, UC-customer-login-customer, UC-sales-person-remove-product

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
| end to end, non-trivial or copy-ok spec (headline) | 34.33 (34–35) |
| end to end, verified against a weak spec | 15.00 (14–16) |
| end to end, non-trivial spec | 33.33 (33–34) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 38.00 (38–38) |
| L2 implemented with the model | 14.00 (13–15) |
| L2 result fields written by the harness | 64.00 (60–68) |
| L2 result fields written by the model | 18.33 (17–19) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 8.33 (8–9) |
| end to end, verified against a weak spec, model wrote code | 4.67 (4–5) |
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
