# L0.5 report — 2003 - qheadache.xml (qwen)

Compiles: 3/4 · rejects a bad example: 2 · ✅ pass 1 · ⚠️ flagged 1 · ❌ fail 2

| | Entry | Kind | Reasons |
|---|---|---|---|
| ❌ | `2.2.3/S1` | requirement | `i.actionCount ≥ 0` is always true for a `Nat` and says nothing; state a real condition on it or drop it |
| ⚠️ | `2.2.4/S1` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ❌ | `3.2.1.4.3/S2` | requirement | does not compile |
| ✅ | `3.2.2.2.1/S2` | requirement | — |
