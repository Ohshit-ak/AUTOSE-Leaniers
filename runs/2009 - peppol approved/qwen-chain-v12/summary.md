## runs/2009 - peppol approved/qwen-chain-v12

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 40.33 (39–42) |
| L1 accepted | 40.00 (39–42) |
| L1 chain (two components) | 2.00 (1–3) |
| L1 single (not split) | 35.67 (34–38) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 2.33 (1–3) |
| L2 components implemented | 33.00 (31–36) |
| L2 components total | 42.00 (40–45) |
| end to end | 31.00 (29–33) |
| end to end, chain | 1.33 (1–2) |
| end to end, single | 29.67 (28–31) |
| L1 attempts per split spec | 2.33 (1–3) |
| minutes | 10.73 (8.85–12.15) |
| weak specs (satisfied by copies and constants) | 11.67 (10–13) |
| end to end, non-trivial spec | 19.33 (17–23) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 25.33 (22–27) |
| L2 implemented with the model | 7.67 (5–9) |
| L2 result fields written by the harness | 40.67 (36–44) |
| L2 result fields written by the model | 11.33 (9–15) |
| end to end, non-trivial spec, model wrote code | 4.33 (4–5) |
| repair loops stopped early (L1 + L2) | 4.00 (3–6) |
| L1 chain with a repaired second `pre` | 0.33 (0–1) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 31.00 (29–33) |
| specs, requirement | 40.33 (39–42) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 0.33 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 7.33 (6–9) |
| unknown-field | 1.00 (0–2) |
| unknown-name | 0.33 (0–1) |
| type-error | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | 0/S6 | second (`ApplyChangesContract`) | po3 | — |
| rep3 | 3.2.4.9/S9 | second (`DetermineOutputContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| single-step spec (not split now) | 0.67 (0–2) |
| real decomposition | 0.67 (0–2) |
| visibility | 0.67 (0–1) |

Not end to end in every repetition (3): 3.1.2.2/S2, 3.2.2/I5, 3.4.2.6/S3

## runs/2009 - peppol approved/qwen-chain-v12-on-v11

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 44.00 (44–44) |
| L1 accepted | 42.00 (41–43) |
| L1 chain (two components) | 1.00 (0–2) |
| L1 single (not split) | 38.00 (38–38) |
| L1 single-fallback | 0.00 (0–0) |
| L1 not decomposable (identity split → single) | 3.00 (3–3) |
| L2 components implemented | 31.33 (30–33) |
| L2 components total | 43.00 (41–45) |
| end to end | 30.33 (30–31) |
| end to end, chain | 0.33 (0–1) |
| end to end, single | 30.00 (30–30) |
| L1 attempts per split spec | 4.11 (3.67–4.67) |
| minutes | 18.36 (17.08–19.83) |
| weak specs (satisfied by copies and constants) | 20.00 (20–20) |
| end to end, non-trivial spec | 12.33 (12–13) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 25.67 (25–27) |
| L2 implemented with the model | 5.67 (5–6) |
| L2 result fields written by the harness | 38.67 (37–41) |
| L2 result fields written by the model | 12.67 (12–13) |
| end to end, non-trivial spec, model wrote code | 3.33 (3–4) |
| repair loops stopped early (L1 + L2) | 6.33 (5–8) |
| L1 chain with a repaired second `pre` | 0.33 (0–1) |
| strength of chain architectures (of 6) | 5.25 (5.00–5.50) (in 2 of 3 repetitions) |
| end to end, requirement | 30.33 (30–31) |
| specs, requirement | 44.00 (44–44) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 | 1.33 (0–3) |
| unknown-field | 0.67 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 9.67 (9–10) |
| unknown-field | 1.00 (0–2) |
| type-error | 0.67 (0–1) |
| syntax | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 4.2/S10 | first (`RetrieveEvidencesContract`) | po3 | — |
| rep3 | 1.1/S4 | first (`ComputeNoticeContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 1.00 (0–2) |

Not end to end in every repetition (13): 0/S6, 3.1.2.2/S2, 3.1.2.9/S1, 3.2.3.1/S1, 3.2.4.10/S4, 3.2.4.9/S9, 3.3.2.3/S1, 3.3.2.9/S3, 3.4.2.6/S3, 3.4.2.9/S2, 4.2/S10, 4.3.1/S8, 4.4.2/S1

## runs/2009 - peppol approved/qwen-chain-v12-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 40.33 (39–42) |
| L1 accepted | 40.33 (39–42) |
| L1 chain (two components) | 1.67 (1–3) |
| L1 single (not split) | 35.67 (34–38) |
| L1 single-fallback | 0.67 (0–1) |
| L1 not decomposable (identity split → single) | 2.33 (1–3) |
| L2 components implemented | 32.67 (31–36) |
| L2 components total | 42.00 (40–45) |
| end to end | 31.00 (30–33) |
| end to end, chain | 1.33 (1–2) |
| end to end, single | 29.67 (29–31) |
| L1 attempts per split spec | 3.00 (3–3) |
| minutes | 11.25 (10.76–11.62) |
| weak specs (satisfied by copies and constants) | 11.67 (10–13) |
| end to end, non-trivial spec | 19.67 (18–23) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 25.33 (22–27) |
| L2 implemented with the model | 7.33 (4–9) |
| L2 result fields written by the harness | 40.00 (35–43) |
| L2 result fields written by the model | 11.33 (7–16) |
| end to end, non-trivial spec, model wrote code | 4.67 (4–5) |
| repair loops stopped early (L1 + L2) | 4.33 (4–5) |
| L1 chain with a repaired second `pre` | 0.33 (0–1) |
| strength of chain architectures (of 6) | 5.00 (5.00–5.00) |
| end to end, requirement | 31.00 (30–33) |
| specs, requirement | 40.33 (39–42) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 0.67 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 7.67 (6–9) |
| unknown-field | 1.00 (0–2) |
| unknown-name | 0.33 (0–1) |
| type-error | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep2 | 0/S6 | second (`ApplyChangesContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| single-step spec (not split now) | 0.67 (0–2) |
| visibility | 0.67 (0–1) |
| real decomposition | 0.33 (0–1) |

Not end to end in every repetition (3): 3.1.2.2/S2, 3.2.2/I5, 3.4.2.6/S3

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
| end to end, non-trivial spec | 12.00 (12–12) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 26.33 (26–27) |
| L2 implemented with the model | 5.00 (5–5) |
| L2 result fields written by the harness | 39.33 (38–41) |
| L2 result fields written by the model | 11.33 (11–12) |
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
| unknown-field | 0.33 (0–1) |
| type-error | 0.33 (0–1) |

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

## runs/2009 - peppol approved/qwen-chain-v5-fallback

3 repetition(s): rep1, rep2, rep3

| metric | mean (min–max) |
|---|---|
| specs | 44.00 (44–44) |
| L1 accepted | 44.00 (44–44) |
| L1 chain (two components) | 1.67 (1–2) |
| L1 single (not split) | 38.00 (38–38) |
| L1 single-fallback | 1.67 (1–2) |
| L1 not decomposable (identity split → single) | 2.67 (2–3) |
| L2 components implemented | 31.67 (30–33) |
| L2 components total | 45.67 (45–46) |
| end to end | 30.00 (29–31) |
| end to end, chain | 0.67 (0–1) |
| end to end, single | 29.33 (29–30) |
| L1 attempts per split spec | 3.56 (3.00–4.00) |
| minutes | 13.48 (11.21–16.70) |
| weak specs (satisfied by copies and constants) | 20.00 (20–20) |
| end to end, non-trivial spec | 12.00 (11–13) |
| weak specs that only pass data through (copy-ok) | 1.00 (1–1) |
| end to end, copy-ok spec | 1.00 (1–1) |
| L2 implemented by the harness skeleton alone | 26.33 (25–27) |
| L2 implemented with the model | 5.33 (5–6) |
| L2 result fields written by the harness | 39.67 (37–41) |
| L2 result fields written by the model | 12.00 (11–13) |
| end to end, non-trivial spec, model wrote code | 3.00 (2–4) |
| repair loops stopped early (L1 + L2) | 5.67 (5–6) |
| L1 chain with a repaired second `pre` | 0.00 (0–0) |
| strength of chain architectures (of 6) | 5.33 (5.00–5.50) |
| end to end, requirement | 30.00 (29–31) |
| specs, requirement | 44.00 (44–44) |

### L1 failures by class

| class | mean (min–max) |
|---|---|
| po2 (fell back to single) | 1.00 (0–2) |
| type-error (fell back to single) | 0.67 (0–1) |

### L2 component failures by class

| class | mean (min–max) |
|---|---|
| po3 | 13.00 (12–14) |
| syntax | 0.67 (0–1) |
| unknown-field | 0.33 (0–1) |

### Specs with exactly one of two components implemented

| rep | spec | failed component | class | structural cause |
|---|---|---|---|---|
| rep1 | 4.2/S10 | first (`RetrieveEvidencesContract`) | po3 | — |
| rep2 | 4.2/S10 | first (`RetrieveEvidencesContract`) | po3 | — |
| rep3 | 1.1/S4 | first (`ComputeNoticeContract`) | po3 | — |

### Accepted two-component architectures under the current routing and static check

| verdict | mean (min–max) |
|---|---|
| real decomposition | 1.67 (1–2) |

Not end to end in every repetition (13): 0/S6, 3.1.2.2/S2, 3.1.2.9/S1, 3.2.3.1/S1, 3.2.4.10/S4, 3.2.4.9/S9, 3.3.2.3/S1, 3.3.2.9/S3, 3.4.2.6/S3, 3.4.2.9/S2, 4.2/S10, 4.3.1/S8, 4.4.2/S1
