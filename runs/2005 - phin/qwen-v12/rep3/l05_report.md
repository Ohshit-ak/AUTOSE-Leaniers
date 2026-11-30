# L0.5 report — 2005 - phin.xml (qwen)

Compiles: 33/43 · rejects a bad example: 23 · ✅ pass 30 · ⚠️ flagged 2 · ❌ fail 11

| | Entry | Kind | Reasons |
|---|---|---|---|
| ✅ | `1/S5` | requirement | — |
| ✅ | `2/I5` | requirement | — |
| ✅ | `2/I8` | requirement | — |
| ✅ | `2.1.1/S1` | requirement | — |
| ✅ | `2.2.1.3/S1` | requirement | — |
| ✅ | `2.2.2.1/S1` | requirement | — |
| ⚠️ | `2.2.2.4/S1` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `2.2.3.1/S1` | requirement | — |
| ❌ | `2.2.3.2/S1` | requirement | does not compile |
| ✅ | `2.2.4.2a/S1` | requirement | — |
| ❌ | `2.2.4.2b/S1` | requirement | does not compile |
| ✅ | `2.2.4.3a/S1` | requirement | — |
| ✅ | `2.2.6.1/S1` | requirement | — |
| ✅ | `2.2.6.2/S1` | requirement | — |
| ✅ | `2.2.6.3/S1` | requirement | — |
| ✅ | `2.2.6.3.a/S1` | requirement | — |
| ❌ | `2.2.6.3.b/S1` | requirement | does not compile |
| ✅ | `2.2.6.3.c/S1` | requirement | — |
| ❌ | `2.2.6.6/S1` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { specimens := [{ id := 1, code := "test1", status := "collected" }, { id := 2, code := "test2", status := "not collected" }], testType := "group" } ∧ ¬ Spec.post { specimens := [{ id := 1, code := "test1", status := "collected" }, { id := 2, code := "test2", status := "not collected" }], testType := "group" } { request := "test request", status := "created" } := by unfold Spec; decide |
| ✅ | `2.2.6.7/S1` | requirement | — |
| ✅ | `2.2.6.9/S1` | requirement | — |
| ✅ | `2.2.6.10/S1` | requirement | — |
| ✅ | `2.2.9.1/S1` | requirement | — |
| ✅ | `2.2.9.2/S1` | requirement | — |
| ✅ | `2.3.1.1/S1` | requirement | — |
| ❌ | `2.3.1.5/S1` | requirement | does not compile |
| ✅ | `2.3.1.6/S1` | requirement | — |
| ❌ | `2.3.2.5.a/S1` | requirement | does not compile |
| ⚠️ | `2.3.3.3/S1` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ❌ | `2.4.1/S1` | requirement | does not compile |
| ❌ | `2.4.2/S1` | requirement | does not compile |
| ✅ | `2.4.3/S1` | requirement | — |
| ✅ | `2.4.4/S1` | requirement | — |
| ✅ | `2.4.11/S1` | requirement | — |
| ✅ | `2.5/S1` | requirement | — |
| ✅ | `2.5.1/S1` | requirement | — |
| ❌ | `2.5.3/S1` | requirement | does not compile |
| ❌ | `2.5.4/S1` | requirement | does not compile |
| ❌ | `2.5.5/S1` | requirement | does not compile |
| ✅ | `2.5.7/S1` | requirement | — |
| ✅ | `2.5.9/S1` | requirement | — |
| ✅ | `2.5.10/S1` | requirement | — |
| ✅ | `2.5.12/S1` | requirement | — |
