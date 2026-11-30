# L0.5 report — 2005 - microcare.xml (qwen)

Compiles: 26/34 · rejects a bad example: 15 · ✅ pass 20 · ⚠️ flagged 5 · ❌ fail 9

| | Entry | Kind | Reasons |
|---|---|---|---|
| ✅ | `2.1.1/I1` | requirement | — |
| ❌ | `2.1.1/I9` | requirement | does not compile |
| ❌ | `2.1.1/I11` | requirement | does not compile |
| ✅ | `2.1.1/I12` | requirement | — |
| ✅ | `2.1.1/I13` | requirement | — |
| ✅ | `1./S2` | requirement | — |
| ✅ | `1./I7` | requirement | — |
| ⚠️ | `1./I11` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `Design Constraints/I1` | requirement | — |
| ✅ | `Design Constraints/I2` | requirement | — |
| ✅ | `Design Constraints/I3` | requirement | — |
| ✅ | `i/S2` | requirement | — |
| ✅ | `Design Constraints/S2` | requirement | — |
| ❌ | `Design Constraints/S5` | requirement | does not compile |
| ❌ | `Design Constraints/I9` | requirement | does not compile |
| ❌ | `Design Constraints/S3#2` | requirement | does not compile |
| ⚠️ | `iii/I5` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `3./S2` | requirement | — |
| ✅ | `3./I5` | requirement | — |
| ✅ | `Design Constraints/S3#4` | requirement | — |
| ✅ | `Design Constraints/S15` | requirement | — |
| ⚠️ | `Design Constraints/S19` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ❌ | `Design Contraints/S3` | requirement | does not compile |
| ❌ | `iv/S3` | requirement | does not compile |
| ⚠️ | `For Second Follow UP/S1` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { syndromes := x.syndromes, clinicalExaminations := x.clinicalExaminations, diagnoses := x.diag |
| ✅ | `Design Constraints/S2#6` | requirement | — |
| ✅ | `Design Constraints/I17` | requirement | — |
| ❌ | `Design Constraints/S9#3` | requirement | does not compile |
| ✅ | `Assumptions/I5` | requirement | — |
| ✅ | `Assumptions/I2#2` | requirement | — |
| ❌ | `Design Constraints/I1#9` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { admin := { username := "admin", password := "password" }, group := { name := "TestGroup" } } ∧ ¬ Spec.post { admin := { username := "admin", password := "password" }, group := { name := "TestGroup" } } { created := true } := by unfold Spec; decide; `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `Design Constraints/I2#9` | requirement | — |
| ✅ | `Design Constraints/I3#9` | requirement | — |
| ⚠️ | `Design Constraints/I4#8` | requirement | could not test whether `post` rejects anything (no field types to vary) |
