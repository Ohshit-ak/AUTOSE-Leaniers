# L0.5 report — 1999 - dii.xml (qwen)

Compiles: 6/8 · rejects a bad example: 4 · ✅ pass 4 · ⚠️ flagged 2 · ❌ fail 2

| | Entry | Kind | Reasons |
|---|---|---|---|
| ✅ | `4.1/I1` | requirement | — |
| ✅ | `4.1/I3` | requirement | — |
| ✅ | `4.1/I6` | requirement | — |
| ❌ | `1/I6` | requirement | does not compile |
| ✅ | `4.14.2/S2` | requirement | — |
| ⚠️ | `4.14.7/I4` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { approved := false, poc := x.poc, disputes := [] } ``` So code verified against this spec need |
| ⚠️ | `4.14.7/I5` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { consolidatedTags := x.tags, length := 0 } ``` So code verified against this spec need not do  |
| ❌ | `Include descriptive definitions AND synonyms for the Information Resource Definition./S1` | requirement | does not compile |
