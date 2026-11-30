# L0.5 report — 2005 - microcare.xml (qwen)

Compiles: 28/34 · rejects a bad example: 16 · ✅ pass 22 · ⚠️ flagged 5 · ❌ fail 7

| | Entry | Kind | Reasons |
|---|---|---|---|
| ✅ | `2.1.1/I1` | requirement | — |
| ✅ | `2.1.1/I9` | requirement | — |
| ❌ | `2.1.1/I11` | requirement | does not compile |
| ✅ | `2.1.1/I12` | requirement | — |
| ✅ | `2.1.1/I13` | requirement | — |
| ✅ | `1./S2` | requirement | — |
| ✅ | `1./I7` | requirement | — |
| ⚠️ | `1./I11` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `Design Constraints/I1` | requirement | — |
| ✅ | `Design Constraints/I2` | requirement | — |
| ⚠️ | `Design Constraints/I3` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `i/S2` | requirement | — |
| ✅ | `Design Constraints/S2` | requirement | — |
| ✅ | `Design Constraints/S5` | requirement | — |
| ⚠️ | `Design Constraints/I9` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ❌ | `Design Constraints/S3#2` | requirement | does not compile |
| ✅ | `iii/I5` | requirement | — |
| ✅ | `3./S2` | requirement | — |
| ✅ | `3./I5` | requirement | — |
| ✅ | `Design Constraints/S3#4` | requirement | — |
| ❌ | `Design Constraints/S15` | requirement | does not compile |
| ✅ | `Design Constraints/S19` | requirement | — |
| ❌ | `Design Contraints/S3` | requirement | does not compile |
| ✅ | `iv/S3` | requirement | — |
| ✅ | `For Second Follow UP/S1` | requirement | — |
| ❌ | `Design Constraints/S2#6` | requirement | does not compile |
| ✅ | `Design Constraints/I17` | requirement | — |
| ⚠️ | `Design Constraints/S9#3` | requirement | compiles, but the generation loop's own checks failed: L0.5: The example gives `Spec.pre` and `Spec.post` different input records. Use exactly the same input record in both. |
| ❌ | `Assumptions/I5` | requirement | does not compile |
| ✅ | `Assumptions/I2#2` | requirement | — |
| ✅ | `Design Constraints/I1#9` | requirement | — |
| ❌ | `Design Constraints/I2#9` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { userGroups := [{ name := "Group1" }], individualUser := { groupName := "Group1", userName := "User1", password := "pass123", verifyPassword := "pass123" } } ∧ ¬ Spec.post { userGroups := [{ name := "Group1" }], individualUser := { groupName := "Group1", userName := "User1", password := "pass123", verifyPassword := "pass123" } } { success := true, message := "User signed in" } := by unfold Spec; decide |
| ✅ | `Design Constraints/I3#9` | requirement | — |
| ⚠️ | `Design Constraints/I4#8` | requirement | could not test whether `post` rejects anything (no field types to vary) |
