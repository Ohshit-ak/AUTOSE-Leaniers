## runs/2009 - peppol approved/qwen-chain-v5-weak2

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 47.00 (47–47) |
| L1 accepted | 44.67 (44–45) |
| L1 chain (two components) | 1.33 (1–2) |
| L1 single (not split) | 42.00 (42–42) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 1.33 (1–2) |
| L2 components implemented | 32.33 (31–34) |
| L2 components total | 46.00 (45–47) |
| end to end | 31.00 (30–32) |
| end to end, chain | 0.67 (0–1) |
| end to end, single | 30.33 (30–31) |
| L1 attempts per split spec | 3.53 (3.33–3.75) |
| minutes | 12.61 (9.96–15.12) |
| weak specs (satisfied by copies and constants) | 17.00 (17–17) |
| end to end, non-trivial or copy-ok spec (headline) | 15.67 (15–16) |
| end to end, verified against a weak spec | 15.33 (15–16) |
| end to end, non-trivial spec | 15.67 (15–16) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 26.67 (26–27) |
| L2 implemented with the model | 5.67 (5–7) |
| L2 result fields written by the harness | 38.00 (37–39) |
| L2 result fields written by the model | 7.67 (7–9) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 2.67 (2–3) |
| end to end, verified against a weak spec, model wrote code | 2.33 (2–3) |
| end to end, non-trivial spec, model wrote code | 2.67 (2–3) |
| repair loops stopped early (L1 + L2) | 6.33 (6–7) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 31.00 (30–32) |
| specs, requirement | 47.00 (47–47) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 2.00 (1–3) |
| unknown-field | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 12.00 (12–12) |
| unknown-field | 1.67 (1–2) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | 1.1/S4 | first (`ComputeNoticeContract`) | po3 | — |
| rep3 | 1.1/S4 | first (`ComputeNoticeContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 1.33 (1–2) |

Not end to end in every repetition (15): 0/I6, 1.1/S4, 1.2/S8, 3.1.2.2/S2, 3.2.2/I6, 3.2.4.9/S3, 3.3.2.2/S2, 3.3.2.3/S1, 3.3.2.9/S3, 3.4.2.3/S1, 3.4.2.6/S3, 3.4.2.9/S2, 4.3.1/I2, 4.4.2/S1, 5.2.1/S19

## runs/2009 - peppol approved/qwen-chain-v5

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 44.00 (44–44) |
| L1 accepted | 42.00 (41–43) |
| L1 chain (two components) | 1.33 (1–2) |
| L1 single (not split) | 38.00 (38–38) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 2.67 (2–3) |
| L2 components implemented | 31.33 (31–32) |
| L2 components total | 43.33 (42–45) |
| end to end | 30.00 (30–30) |
| end to end, chain | 1.00 (1–1) |
| end to end, single | 29.00 (29–29) |
| L1 attempts per split spec | 3.47 (3.00–3.75) |
| minutes | 12.17 (10.51–13.23) |
| weak specs (satisfied by copies and constants) | 20.00 (20–20) |
| end to end, non-trivial or copy-ok spec (headline) | 12.00 (12–12) |
| end to end, verified against a weak spec | 18.00 (18–18) |
| end to end, non-trivial spec | 12.00 (12–12) |
| weak specs that only pass data through (copy-ok) | 0.00 (0–0) |
| end to end, copy-ok spec | 0.00 (0–0) |
| L2 implemented by the harness skeleton alone | 26.33 (26–27) |
| L2 implemented with the model | 5.00 (5–5) |
| L2 result fields written by the harness | 39.33 (38–41) |
| L2 result fields written by the model | 11.33 (11–12) |
| end to end, non-trivial or copy-ok spec, model wrote code (headline) | 3.00 (3–3) |
| end to end, verified against a weak spec, model wrote code | 2.00 (2–2) |
| end to end, non-trivial spec, model wrote code | 3.00 (3–3) |
| repair loops stopped early (L1 + L2) | 7.00 (6–8) |
| L1 chain with a repaired second `pre` | 0.33 (0–1) |
| strength of chain architectures (of 6) | 5.17 (5.00–5.50) |
| end to end, requirement | 30.00 (30–30) |
| specs, requirement | 44.00 (44–44) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 1.33 (0–2) |
| type-error | 0.33 (0–1) |
| unknown-field | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 11.00 (11–11) |
| syntax | 0.67 (0–1) |
| unknown-field | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 4.2/S10 | first (`ComputeEvidenceRetrievalContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 1.33 (1–2) |

Not end to end in every repetition (14): 0/S17, 0/S6, 3.1.2.2/S2, 3.1.2.9/S1, 3.2.3.1/S1, 3.2.4.10/S4, 3.2.4.9/S9, 3.3.2.3/S1, 3.3.2.9/S3, 3.4.2.6/S3, 3.4.2.9/S2, 4.2/S10, 4.3.1/S8, 4.4.2/S1
