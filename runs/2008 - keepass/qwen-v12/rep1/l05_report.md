# L0.5 report — 2008 - keepass.xml (qwen)

Compiles: 30/33 · rejects a bad example: 21 · ✅ pass 22 · ⚠️ flagged 5 · ❌ fail 6

| | Entry | Kind | Reasons |
|---|---|---|---|
| ✅ | `2.5/I4` | requirement | — |
| ✅ | `3.1.3/R1` | requirement | — |
| ✅ | `3.3.1/S1` | requirement | — |
| ✅ | `3.3.1/S2` | requirement | — |
| ✅ | `3.4.1/S4` | requirement | — |
| ✅ | `3.5.1/S4` | requirement | — |
| ✅ | `3.6.1/S2` | requirement | — |
| ⚠️ | `3.6.1/S3` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `3.6.3/R7` | requirement | — |
| ✅ | `3.6.3/R8` | requirement | — |
| ✅ | `3.8.1/S1` | requirement | — |
| ❌ | `3.9.1/S3` | requirement | `post` accepted every changed output we tried (each field of the example output changed in turn), so it does not constrain the output |
| ✅ | `3.10.1/S1` | requirement | — |
| ✅ | `3.10.1/S4` | requirement | — |
| ✅ | `3.10.1/S6` | requirement | — |
| ⚠️ | `3.10.3/R11` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `3.11.1/S1` | requirement | — |
| ✅ | `3.11.1/S2` | requirement | — |
| ✅ | `3.11.1/S5` | requirement | — |
| ✅ | `3.11.3/R15` | requirement | — |
| ❌ | `3.12.1/S1` | requirement | does not compile |
| ✅ | `3.13.1/S1` | requirement | — |
| ❌ | `3.13.3/S1` | requirement | does not compile |
| ✅ | `3.14.1/S1` | requirement | — |
| ❌ | `3.14.1/S6` | requirement | `post` fixes `o.message` elsewhere, so `o.message = "Language changed to " ++ i.language ++ "." ↔ o.message ≠ "No language change available."` only says `("Language changed to " ++ i.language ++ ".") = "Language changed to " ++ i.language ++ "." ↔ ("Language changed to " ++ i.language ++ ".") ≠ "No language change available."` about the input, and `pre` does not ensure that: no implementation can make it true. If the requirement assumes it, add it to `pre`; if the output should differ from the input (e.g. keep only the elements that satisfy it), change the condition that fixes `o.message`. |
| ✅ | `3.15.1/I3` | requirement | — |
| ✅ | `3.18.2/R30` | requirement | — |
| ✅ | `3.19.2/R31` | requirement | — |
| ❌ | `3.20.1/S4` | requirement | does not compile |
| ❌ | `3.21.1/S2` | requirement | `post` accepted every changed output we tried (each field of the example output changed in turn), so it does not constrain the output |
| ⚠️ | `3.21.1/S3` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …); could not test whether `post` rejects anything (no field types to vary) |
| ⚠️ | `3.21.1/S4` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ⚠️ | `3.21.2/R32` | requirement | could not test whether `post` rejects anything (no field types to vary) |
