# L0.5 report — 2009 - video search.xml (qwen)

Compiles: 20/21 · rejects a bad example: 13 · ✅ pass 17 · ⚠️ flagged 2 · ❌ fail 2

| | Entry | Kind | Reasons |
|---|---|---|---|
| ✅ | `REQ-1` | requirement | — |
| ✅ | `REQ-2` | requirement | — |
| ✅ | `REQ-3` | requirement | — |
| ✅ | `REQ-4` | requirement | — |
| ✅ | `REQ-5` | requirement | — |
| ✅ | `REQ-6` | requirement | — |
| ✅ | `REQ-1#2` | requirement | — |
| ⚠️ | `REQ-2#2` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { sites := x.sites } ``` So code verified against this spec need not do anything the requiremen |
| ✅ | `REQ-3#2` | requirement | — |
| ✅ | `REQ-4#2` | requirement | — |
| ❌ | `REQ-5#2` | requirement | does not compile |
| ✅ | `REQ-6#2` | requirement | — |
| ✅ | `REQ-7#2` | requirement | — |
| ⚠️ | `REQ-8` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `REQ-1#3` | requirement | — |
| ✅ | `REQ-2#3` | requirement | — |
| ✅ | `REQ-3#3` | requirement | — |
| ❌ | `REQ-4#3` | requirement | `post` accepted every changed output we tried (each field of the example output changed in turn), so it does not constrain the output |
| ✅ | `REQ-5#3` | requirement | — |
| ✅ | `REQ-6#3` | requirement | — |
| ✅ | `REQ-7#3` | requirement | — |
