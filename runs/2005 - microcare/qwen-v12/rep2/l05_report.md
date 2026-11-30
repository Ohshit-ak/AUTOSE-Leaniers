# L0.5 report — 2005 - microcare.xml (qwen)

Compiles: 28/34 · rejects a bad example: 14 · ✅ pass 20 · ⚠️ flagged 7 · ❌ fail 7

| | Entry | Kind | Reasons |
|---|---|---|---|
| ❌ | `2.1.1/I1` | requirement | does not compile |
| ⚠️ | `2.1.1/I9` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { validatedForms := x.forms, rejectedForms := [] } ``` So code verified against this spec need  |
| ✅ | `2.1.1/I11` | requirement | — |
| ✅ | `2.1.1/I12` | requirement | — |
| ✅ | `2.1.1/I13` | requirement | — |
| ✅ | `1./S2` | requirement | — |
| ❌ | `1./I7` | requirement | does not compile |
| ⚠️ | `1./I11` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `Design Constraints/I1` | requirement | — |
| ✅ | `Design Constraints/I2` | requirement | — |
| ✅ | `Design Constraints/I3` | requirement | — |
| ✅ | `i/S2` | requirement | — |
| ✅ | `Design Constraints/S2` | requirement | — |
| ⚠️ | `Design Constraints/S5` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { warning := false, newNames := x.names } ``` So code verified against this spec need not do an |
| ❌ | `Design Constraints/I9` | requirement | does not compile |
| ✅ | `Design Constraints/S3#2` | requirement | — |
| ✅ | `iii/I5` | requirement | — |
| ✅ | `3./S2` | requirement | — |
| ✅ | `3./I5` | requirement | — |
| ❌ | `Design Constraints/S3#4` | requirement | does not compile |
| ❌ | `Design Constraints/S15` | requirement | does not compile |
| ✅ | `Design Constraints/S19` | requirement | — |
| ✅ | `Design Contraints/S3` | requirement | — |
| ✅ | `iv/S3` | requirement | — |
| ✅ | `For Second Follow UP/S1` | requirement | — |
| ⚠️ | `Design Constraints/S2#6` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ❌ | `Design Constraints/I17` | requirement | does not compile |
| ✅ | `Design Constraints/S9#3` | requirement | — |
| ❌ | `Assumptions/I5` | requirement | does not compile |
| ✅ | `Assumptions/I2#2` | requirement | — |
| ⚠️ | `Design Constraints/I1#9` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { created := false, group := none } ``` So code verified against this spec need not do anything |
| ⚠️ | `Design Constraints/I2#9` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ⚠️ | `Design Constraints/I3#9` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `Design Constraints/I4#8` | requirement | — |
