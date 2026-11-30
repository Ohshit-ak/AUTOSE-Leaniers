# L0.5 report — 2009 - peppol approved.xml (qwen)

Compiles: 50/59 · rejects a bad example: 37 · ✅ pass 39 · ⚠️ flagged 8 · ❌ fail 12

| | Entry | Kind | Reasons |
|---|---|---|---|
| ❌ | `0/S1` | requirement | `post` accepted every changed output we tried (each field of the example output changed in turn), so it does not constrain the output |
| ✅ | `0/S5` | requirement | — |
| ✅ | `0/S6` | requirement | — |
| ❌ | `0/I2` | requirement | does not compile |
| ⚠️ | `0/I6` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { vcdPackage := x.evidences, metadata := x.metadata, context := x.context } ``` So code verifie |
| ✅ | `0/S17` | requirement | — |
| ❌ | `1.1/S1` | requirement | does not compile |
| ✅ | `1.1/S4` | requirement | — |
| ❌ | `1.1/I2` | requirement | does not compile |
| ✅ | `1.1/I8` | requirement | — |
| ✅ | `1.2/S8` | requirement | — |
| ✅ | `1.2/S34` | requirement | — |
| ✅ | `2.3.1/I1` | requirement | — |
| ✅ | `2.3.2.1/S3` | requirement | — |
| ✅ | `2.3.2.4/S7` | requirement | — |
| ⚠️ | `2.3.3.3/I19` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `3.1.2.1/S2` | requirement | — |
| ✅ | `3.1.2.2/S2` | requirement | — |
| ✅ | `3.1.2.8/S3` | requirement | — |
| ✅ | `3.1.2.9/S1` | requirement | — |
| ✅ | `3.1.2.12/S4` | requirement | — |
| ✅ | `3.2.2/I5` | requirement | — |
| ❌ | `3.2.2/I6` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { data := "someData" } ∧ ¬ Spec.post { data := "someData" } { processed := true } := by unfold Spec; decide |
| ✅ | `3.2.3.1/S1` | requirement | — |
| ❌ | `3.2.3.2/S1` | requirement | does not compile |
| ✅ | `3.2.4.4/S1` | requirement | — |
| ✅ | `3.2.4.7/S1` | requirement | — |
| ✅ | `3.2.4.9/S3` | requirement | — |
| ✅ | `3.2.4.9/S9` | requirement | — |
| ✅ | `3.2.4.9/S11` | requirement | — |
| ✅ | `3.2.4.10/S4` | requirement | — |
| ⚠️ | `3.3.2.2/S2` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `3.3.2.3/S1` | requirement | — |
| ❌ | `3.3.2.4/S2` | requirement | does not compile |
| ❌ | `3.3.2.4/S3` | requirement | does not compile |
| ✅ | `3.3.2.9/S3` | requirement | — |
| ✅ | `3.3.2.12/S6` | requirement | — |
| ⚠️ | `3.4.2.3/S1` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { results := [] } ``` So code verified against this spec need not do anything the requirement a |
| ✅ | `3.4.2.4/S3` | requirement | — |
| ✅ | `3.4.2.6/S3` | requirement | — |
| ✅ | `3.4.2.8/S8` | requirement | — |
| ✅ | `3.4.2.9/S2` | requirement | — |
| ⚠️ | `4.1.2/S8` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `4.2/S9` | requirement | — |
| ✅ | `4.2/S10` | requirement | — |
| ⚠️ | `4.3.1/I2` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `4.3.1/S6` | requirement | — |
| ❌ | `4.3.1/S8` | requirement | does not compile |
| ✅ | `4.3.1/S11` | requirement | — |
| ✅ | `4.3.1/S1#2` | requirement | — |
| ✅ | `4.4.1/S5` | requirement | — |
| ✅ | `4.4.2/S1` | requirement | — |
| ⚠️ | `4.4.2/S3` | requirement | could not test whether `post` rejects anything (example not in `Spec.post {…} {…}` form) |
| ❌ | `5.1/S2` | requirement | does not compile |
| ❌ | `5.1/S3` | requirement | does not compile |
| ⚠️ | `5.1/S6` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ❌ | `5.2.1/S19` | requirement | `post` fixes `o.guidanceProvided` elsewhere, so `o.guidanceProvided = true ↔ ∀ v ∈ i.vcdServiceProviders, v ≠ "" ∧ ∀ e ∈ i.evidenceStructures, e ≠ "" ∧ ∃ g ∈ i.evidenceStructures, g.contains "general information" ∧ ∃ p ∈ i.vcdServiceProviders, p.contains "trusted party"` only says `(true) = true ↔ ∀ v ∈ i.vcdServiceProviders, v ≠ "" ∧ ∀ e ∈ i.evidenceStructures, e ≠ "" ∧ ∃ g ∈ i.evidenceStructures, g.contains "general information" ∧ ∃ p ∈ i.vcdServiceProviders, p.contains "trusted party"` about the input, and `pre` does not ensure that: no implementation can make it true. If the requirement assumes it, add it to `pre`; if the output should differ from the input (e.g. keep only the elements that satisfy it), change the condition that fixes `o.guidanceProvided`. |
| ✅ | `5.2.2/S18` | requirement | — |
| ✅ | `5.3/S6` | requirement | — |
