# L0.5 report — 1998 - themas.xml (qwen)

Compiles: 22/30 · rejects a bad example: 17 · ✅ pass 17 · ⚠️ flagged 2 · ❌ fail 11

| | Entry | Kind | Reasons |
|---|---|---|---|
| ✅ | `2.4/S4` | requirement | — |
| ✅ | `3.1.1.1.3/S1` | requirement | — |
| ✅ | `3.1.1.2.1/S1` | requirement | — |
| ❌ | `3.1.1.2.3/S2` | requirement | `post` contains `∀ t ∈ i.thermostats, t.id ≠ 0`, which never mentions the output `o`: it is a fact about the input that `pre` does not ensure, so no implementation can make it true. If the requirement assumes it, move it to `pre`; otherwise remove it. Every condition of `post` must say something about `o`. |
| ✅ | `3.1.1.3.1/S1` | requirement | — |
| ✅ | `3.1.1.3.3/S1` | requirement | — |
| ❌ | `3.1.1.3.3/S2` | requirement | does not compile |
| ✅ | `3.1.3.3/S1` | requirement | — |
| ✅ | `3.1.3.3/S3` | requirement | — |
| ⚠️ | `3.1.3.3/S4` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ❌ | `3.1.3.3/S6` | requirement | does not compile |
| ✅ | `3.1.4.1.1/S1` | requirement | — |
| ❌ | `3.1.4.1.3/S1` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { reportedTemp := 101, setting := 100, upperLimit := 150, lowerLimit := 50 } ∧ ¬ Spec.post { reportedTemp := 101, setting := 100, upperLimit := 150, lowerLimit := 50 } { status := "within limits" } := by unfold Spec; decide |
| ⚠️ | `3.1.4.1.3/S2` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ❌ | `3.1.5.1.1/S2` | requirement | `i.runningUnits ≥ 0` is always true for a `Nat` and says nothing; state a real condition on it or drop it |
| ✅ | `3.1.5.1.3/S3` | requirement | — |
| ✅ | `3.1.5.1.3/S4` | requirement | — |
| ✅ | `3.1.5.1.3/S5` | requirement | — |
| ❌ | `3.1.5.1.3/S6` | requirement | does not compile |
| ❌ | `3.1.5.1.3/S7` | requirement | does not compile |
| ✅ | `3.1.5.3.3/S2` | requirement | — |
| ✅ | `3.1.6.3/S1` | requirement | — |
| ✅ | `3.1.6.3/S5` | requirement | — |
| ❌ | `3.1.6.3/S6` | requirement | does not compile |
| ✅ | `3.1.7.3/S1` | requirement | — |
| ✅ | `3.1.7.3/S2` | requirement | — |
| ❌ | `3.1.7.3/S5` | requirement | does not compile |
| ❌ | `3.1.9.1/S1` | requirement | does not compile |
| ✅ | `3.1.10.3/S3` | requirement | — |
| ❌ | `3.1.10.3/I2` | requirement | does not compile |
