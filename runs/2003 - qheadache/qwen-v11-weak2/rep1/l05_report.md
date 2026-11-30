# L0.5 report — 2003 - qheadache.xml (qwen)

Compiles: 4/4 · rejects a bad example: 3 · ✅ pass 3 · ⚠️ flagged 0 · ❌ fail 1

| | Entry | Kind | Reasons |
|---|---|---|---|
| ✅ | `2.2.3/S1` | requirement | — |
| ✅ | `2.2.4/S1` | requirement | — |
| ❌ | `3.2.1.4.3/S2` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { selectedBlock := { position := 10 }, otherBlocks := [{ position := 15 }], distance := 10 } ∧ ¬ Spec.post { selectedBlock := { position := 10 }, otherBlocks := [{ position := 15 }], distance := 10 } { selectedBlock := { position := 10 }, otherBlocks := [{ position := 15 }], accepted := true } := by unfold Spec; decide |
| ✅ | `3.2.2.2.1/S2` | requirement | — |
