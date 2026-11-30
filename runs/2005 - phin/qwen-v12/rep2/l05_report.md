# L0.5 report — 2005 - phin.xml (qwen)

Compiles: 36/43 · rejects a bad example: 22 · ✅ pass 26 · ⚠️ flagged 8 · ❌ fail 9

| | Entry | Kind | Reasons |
|---|---|---|---|
| ✅ | `1/S5` | requirement | — |
| ✅ | `2/I5` | requirement | — |
| ✅ | `2/I8` | requirement | — |
| ✅ | `2.1.1/S1` | requirement | — |
| ❌ | `2.2.1.3/S1` | requirement | does not compile |
| ❌ | `2.2.2.1/S1` | requirement | does not compile |
| ✅ | `2.2.2.4/S1` | requirement | — |
| ⚠️ | `2.2.3.1/S1` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ⚠️ | `2.2.3.2/S1` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ⚠️ | `2.2.4.2a/S1` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { caseId := x.caseId, jurisdiction := x.jurisdiction, suspectedAgent := x.suspectedAgent, diagn |
| ⚠️ | `2.2.4.2b/S1` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `2.2.4.3a/S1` | requirement | — |
| ✅ | `2.2.6.1/S1` | requirement | — |
| ⚠️ | `2.2.6.2/S1` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `2.2.6.3/S1` | requirement | — |
| ✅ | `2.2.6.3.a/S1` | requirement | — |
| ❌ | `2.2.6.3.b/S1` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { collectionMethod := { method := "Swab" }, location := { geocode := none }, source := { type := "Air" }, nature := "Dust", qualityControl := "Pass", beginDateTime := "2023-01-01T00:00:00", endDateTime := "2023-01-01T01:00:00", originalVolume := 100, testedVolume := 50 } ∧ ¬ Spec.post { collectionMethod := { method := "Swab" }, location := { geocode := none }, source := { type := "Air" }, nature := "Dust", qualityControl := "Pass", beginDateTime := "2023-01-01T00:00:00", endDateTime := "2023-01-01T01:00:00", originalVolume := 100, testedVolume := 50 } { collectionMethod := { method := "Swab" }, location := { geocode := none }, source := { type := "Air" }, nature := "Dust", qualityControl := "Pass", beginDateTime := "2023-01-01T00:00:00", endDateTime := "2023-01-01T01:00:00", originalVolume := 100, testedVolume := 50 } := by unfold Spec; decide |
| ✅ | `2.2.6.3.c/S1` | requirement | — |
| ❌ | `2.2.6.6/S1` | requirement | does not compile |
| ✅ | `2.2.6.7/S1` | requirement | — |
| ✅ | `2.2.6.9/S1` | requirement | — |
| ⚠️ | `2.2.6.10/S1` | requirement | compiles, but the generation loop's own checks failed: L0.5: The example gives `Spec.pre` and `Spec.post` different input records. Use exactly the same input record in both. |
| ⚠️ | `2.2.9.1/S1` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `2.2.9.2/S1` | requirement | — |
| ✅ | `2.3.1.1/S1` | requirement | — |
| ✅ | `2.3.1.5/S1` | requirement | — |
| ✅ | `2.3.1.6/S1` | requirement | — |
| ❌ | `2.3.2.5.a/S1` | requirement | does not compile |
| ✅ | `2.3.3.3/S1` | requirement | — |
| ⚠️ | `2.4.1/S1` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { results := [] } ``` So code verified against this spec need not do anything the requirement a |
| ❌ | `2.4.2/S1` | requirement | does not compile |
| ✅ | `2.4.3/S1` | requirement | — |
| ❌ | `2.4.4/S1` | requirement | does not compile |
| ✅ | `2.4.11/S1` | requirement | — |
| ✅ | `2.5/S1` | requirement | — |
| ✅ | `2.5.1/S1` | requirement | — |
| ✅ | `2.5.3/S1` | requirement | — |
| ❌ | `2.5.4/S1` | requirement | does not compile |
| ❌ | `2.5.5/S1` | requirement | does not compile |
| ✅ | `2.5.7/S1` | requirement | — |
| ✅ | `2.5.9/S1` | requirement | — |
| ✅ | `2.5.10/S1` | requirement | — |
| ✅ | `2.5.12/S1` | requirement | — |
