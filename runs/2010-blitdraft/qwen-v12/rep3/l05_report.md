# L0.5 report — 2010-blitdraft.xml (qwen)

Compiles: 10/13 · rejects a bad example: 6 · ✅ pass 7 · ⚠️ flagged 2 · ❌ fail 4

| | Entry | Kind | Reasons |
|---|---|---|---|
| ❌ | `2.1.1.2.1.1/S1` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { username := "testUser", password := "wrongPassword", roles := [], adminUser := { username := "adminUser", password := "adminPassword", roles := [Role.mk "admin"] } } ∧ ¬ Spec.post { username := "testUser", password := "wrongPassword", roles := [], adminUser := { username := "adminUser", password := "adminPassword", roles := [Role.mk "admin"] } } { user := User.mk "testUser" "wrongPassword" [], success := true } := by unfold Spec; decide |
| ❌ | `2.1.1.2.1.5/S1` | requirement | does not compile |
| ⚠️ | `2.1.1.2.1.6/S1` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …); could not test whether `post` rejects anything (no field types to vary) |
| ⚠️ | `2.1.1.2.1.7/S1` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `2.1.1.2.1.8/S1` | requirement | — |
| ✅ | `2.1.1.2.1.9/S1` | requirement | — |
| ❌ | `2.1.1.2.1.10/S1` | requirement | does not compile |
| ✅ | `2.1.1.2.1.11/S1` | requirement | — |
| ✅ | `2.2.1.1/S1` | requirement | — |
| ❌ | `2.3.1.1/S1` | requirement | does not compile |
| ✅ | `2.5.2.4/S1` | requirement | — |
| ✅ | `2.6.3.1/S1` | requirement | — |
| ✅ | `2.6.3.4/S1` | requirement | — |
