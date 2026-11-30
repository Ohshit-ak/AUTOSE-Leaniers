# L0.5 report — 1998 - themas.xml (qwen)

Compiles: 24/30 · rejects a bad example: 19 · ✅ pass 19 · ⚠️ flagged 4 · ❌ fail 7

| | Entry | Kind | Reasons |
|---|---|---|---|
| ✅ | `2.4/S4` | requirement | — |
| ✅ | `3.1.1.1.3/S1` | requirement | — |
| ✅ | `3.1.1.2.1/S1` | requirement | — |
| ✅ | `3.1.1.2.3/S2` | requirement | — |
| ✅ | `3.1.1.3.1/S1` | requirement | — |
| ✅ | `3.1.1.3.3/S1` | requirement | — |
| ❌ | `3.1.1.3.3/S2` | requirement | does not compile |
| ✅ | `3.1.3.3/S1` | requirement | — |
| ❌ | `3.1.3.3/S3` | requirement | does not compile |
| ⚠️ | `3.1.3.3/S4` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `3.1.3.3/S6` | requirement | — |
| ✅ | `3.1.4.1.1/S1` | requirement | — |
| ❌ | `3.1.4.1.3/S1` | requirement | does not compile |
| ⚠️ | `3.1.4.1.3/S2` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `3.1.5.1.1/S2` | requirement | — |
| ✅ | `3.1.5.1.3/S3` | requirement | — |
| ✅ | `3.1.5.1.3/S4` | requirement | — |
| ✅ | `3.1.5.1.3/S5` | requirement | — |
| ✅ | `3.1.5.1.3/S6` | requirement | — |
| ❌ | `3.1.5.1.3/S7` | requirement | does not compile |
| ⚠️ | `3.1.5.3.3/S2` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `3.1.6.3/S1` | requirement | — |
| ⚠️ | `3.1.6.3/S5` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ❌ | `3.1.6.3/S6` | requirement | does not compile |
| ✅ | `3.1.7.3/S1` | requirement | — |
| ✅ | `3.1.7.3/S2` | requirement | — |
| ❌ | `3.1.7.3/S5` | requirement | does not compile |
| ✅ | `3.1.9.1/S1` | requirement | — |
| ✅ | `3.1.10.3/S3` | requirement | — |
| ❌ | `3.1.10.3/I2` | requirement | does not compile |
