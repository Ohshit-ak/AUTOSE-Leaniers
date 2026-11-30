# L0.5 report — 2008 - keepass.xml (qwen)

Compiles: 29/33 · rejects a bad example: 20 · ✅ pass 21 · ⚠️ flagged 6 · ❌ fail 6

| | Entry | Kind | Reasons |
|---|---|---|---|
| ✅ | `2.5/I4` | requirement | — |
| ✅ | `3.1.3/R1` | requirement | — |
| ⚠️ | `3.3.1/S1` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `3.3.1/S2` | requirement | — |
| ✅ | `3.4.1/S4` | requirement | — |
| ❌ | `3.5.1/S4` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { query := "a", items := ["apple", "banana", "apricot", "avocado"] } ∧ ¬ Spec.post { query := "a", items := ["apple", "banana", "apricot", "avocado"] } { results := [], length := 0 } := by unfold Spec; decide |
| ❌ | `3.6.1/S2` | requirement | does not compile |
| ⚠️ | `3.6.1/S3` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `3.6.3/R7` | requirement | — |
| ✅ | `3.6.3/R8` | requirement | — |
| ✅ | `3.8.1/S1` | requirement | — |
| ✅ | `3.9.1/S3` | requirement | — |
| ✅ | `3.10.1/S1` | requirement | — |
| ✅ | `3.10.1/S4` | requirement | — |
| ✅ | `3.10.1/S6` | requirement | — |
| ⚠️ | `3.10.3/R11` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `3.11.1/S1` | requirement | — |
| ✅ | `3.11.1/S2` | requirement | — |
| ✅ | `3.11.1/S5` | requirement | — |
| ✅ | `3.11.3/R15` | requirement | — |
| ✅ | `3.12.1/S1` | requirement | — |
| ✅ | `3.13.1/S1` | requirement | — |
| ✅ | `3.13.3/S1` | requirement | — |
| ✅ | `3.14.1/S1` | requirement | — |
| ❌ | `3.14.1/S6` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { language := "en" } ∧ ¬ Spec.post { language := "en" } { transferred := false, languageChosen := true, language := "English" } := by unfold Spec; decide |
| ❌ | `3.15.1/I3` | requirement | does not compile |
| ✅ | `3.18.2/R30` | requirement | — |
| ✅ | `3.19.2/R31` | requirement | — |
| ❌ | `3.20.1/S4` | requirement | does not compile |
| ❌ | `3.21.1/S2` | requirement | does not compile |
| ⚠️ | `3.21.1/S3` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …); could not test whether `post` rejects anything (no field types to vary) |
| ⚠️ | `3.21.1/S4` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ⚠️ | `3.21.2/R32` | requirement | could not test whether `post` rejects anything (no field types to vary) |
