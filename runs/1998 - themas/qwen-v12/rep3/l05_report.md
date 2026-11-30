# L0.5 report — 1998 - themas.xml (qwen)

Compiles: 24/30 · rejects a bad example: 21 · ✅ pass 19 · ⚠️ flagged 5 · ❌ fail 6

| | Entry | Kind | Reasons |
|---|---|---|---|
| ✅ | `2.4/S4` | requirement | — |
| ✅ | `3.1.1.1.3/S1` | requirement | — |
| ✅ | `3.1.1.2.1/S1` | requirement | — |
| ✅ | `3.1.1.2.3/S2` | requirement | — |
| ✅ | `3.1.1.3.1/S1` | requirement | — |
| ✅ | `3.1.1.3.3/S1` | requirement | — |
| ✅ | `3.1.1.3.3/S2` | requirement | — |
| ✅ | `3.1.3.3/S1` | requirement | — |
| ❌ | `3.1.3.3/S3` | requirement | does not compile |
| ✅ | `3.1.3.3/S4` | requirement | — |
| ❌ | `3.1.3.3/S6` | requirement | does not compile |
| ✅ | `3.1.4.1.1/S1` | requirement | — |
| ✅ | `3.1.4.1.3/S1` | requirement | — |
| ⚠️ | `3.1.4.1.3/S2` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `3.1.5.1.1/S2` | requirement | — |
| ⚠️ | `3.1.5.1.3/S3` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `3.1.5.1.3/S4` | requirement | — |
| ✅ | `3.1.5.1.3/S5` | requirement | — |
| ❌ | `3.1.5.1.3/S6` | requirement | does not compile |
| ✅ | `3.1.5.1.3/S7` | requirement | — |
| ✅ | `3.1.5.3.3/S2` | requirement | — |
| ✅ | `3.1.6.3/S1` | requirement | — |
| ⚠️ | `3.1.6.3/S5` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ⚠️ | `3.1.6.3/S6` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `3.1.7.3/S1` | requirement | — |
| ❌ | `3.1.7.3/S2` | requirement | does not compile |
| ❌ | `3.1.7.3/S5` | requirement | `post` accepted every changed output we tried (each field of the example output changed in turn), so it does not constrain the output |
| ⚠️ | `3.1.9.1/S1` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { thermostats := [], succeeded := false } ``` So code verified against this spec need not do an |
| ✅ | `3.1.10.3/S3` | requirement | — |
| ❌ | `3.1.10.3/I2` | requirement | does not compile |
