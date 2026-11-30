# L0.5 report — 2007-eirene_fun_7-2.xml (qwen)

Compiles: 115/129 · rejects a bad example: 82 · ✅ pass 89 · ⚠️ flagged 21 · ❌ fail 19

| | Entry | Kind | Reasons |
|---|---|---|---|
| ✅ | `2.3.4` | requirement | — |
| ❌ | `2.3.12` | requirement | `post` accepted every changed output we tried (each field of the example output changed in turn), so it does not constrain the output |
| ✅ | `2.4.5` | requirement | — |
| ✅ | `3.2.2` | requirement | — |
| ✅ | `3.4.4` | requirement | — |
| ✅ | `3.5.1` | requirement | — |
| ✅ | `3.5.8` | requirement | — |
| ✅ | `4.1.2` | requirement | — |
| ✅ | `5.2.2ii` | requirement | — |
| ✅ | `5.2.2iii` | requirement | — |
| ✅ | `5.2.2v` | requirement | — |
| ❌ | `5.2.2.3i` | requirement | `post` fixes `o.engineNumber`, `o.trainNumber` elsewhere, so `o.trainNumber.isNone → o.engineNumber.isSome` only says `(i.trainNumber).isNone → (i.engineNumber).isSome` about the input, and `pre` does not ensure that: no implementation can make it true. If the requirement assumes it, add it to `pre`; if the output should differ from the input (e.g. keep only the elements that satisfy it), change the condition that fixes `o.engineNumber`, `o.trainNumber`.; `post` fixes `o.engineNumber`, `o.coachNumber` elsewhere, so `o.engineNumber.isNone → o.coachNumber.isSome` only says `(i.engineNumber).isNone → (i.coachNumber).isSome` about the input, and `pre` does not ensure that: no implementation can make it true. If the requirement assumes it, add it to `pre`; if the output should differ from the input (e.g. keep only the elements that satisfy it), change the condition that fixes `o.engineNumber`, `o.coachNumber`.; `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `5.2.2.7` | requirement | — |
| ✅ | `5.2.2.15` | requirement | — |
| ✅ | `5.2.2.17` | requirement | — |
| ⚠️ | `5.2.2.19` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ⚠️ | `5.2.2.20` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `5.2.2.24` | requirement | — |
| ✅ | `5.2.2.30` | requirement | — |
| ✅ | `5.2.2.31` | requirement | — |
| ❌ | `5.2.2.37` | requirement | does not compile |
| ✅ | `5.2.2.42` | requirement | — |
| ✅ | `5.2.2.46` | requirement | — |
| ✅ | `5.2.2.47` | requirement | — |
| ✅ | `5.2.2.55` | requirement | — |
| ✅ | `5.2.2.57` | requirement | — |
| ✅ | `5.2.2.58` | requirement | — |
| ❌ | `5.2.2.59` | requirement | does not compile |
| ✅ | `5.2.2.60` | requirement | — |
| ✅ | `5.2.2.61` | requirement | — |
| ✅ | `5.2.2.62` | requirement | — |
| ✅ | `5.2.2.74` | requirement | — |
| ⚠️ | `5.2.3.4` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ❌ | `5.2.3.8` | requirement | `post` accepted every changed output we tried (each field of the example output changed in turn), so it does not constrain the output |
| ✅ | `5.2.3.9` | requirement | — |
| ✅ | `5.2.3.12` | requirement | — |
| ✅ | `5.2.3.13` | requirement | — |
| ✅ | `5.2.3.17` | requirement | — |
| ✅ | `5.2.3.25` | requirement | — |
| ✅ | `5.2.3.25i` | requirement | — |
| ✅ | `5.2.3.25iii` | requirement | — |
| ✅ | `5.2.3.25ix` | requirement | — |
| ✅ | `5.2.3.25x` | requirement | — |
| ❌ | `5.2.3.26` | requirement | does not compile |
| ✅ | `5.2.3.27` | requirement | — |
| ✅ | `5.2.3.28i` | requirement | — |
| ✅ | `5.2.3.29` | requirement | — |
| ❌ | `5.2.3.30` | requirement | does not compile |
| ✅ | `5.2.3.31` | requirement | — |
| ✅ | `5.2.3.32` | requirement | — |
| ⚠️ | `5.2.3.34` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ⚠️ | `5.2.3.35` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `5.2.3.36` | requirement | — |
| ⚠️ | `5.2.3.37` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `5.2.3.38` | requirement | — |
| ✅ | `5.2.3.40` | requirement | — |
| ❌ | `5.2.3.41` | requirement | `post` accepted every changed output we tried (each field of the example output changed in turn), so it does not constrain the output |
| ❌ | `5.2.4.4` | requirement | does not compile |
| ✅ | `5.3.3` | requirement | — |
| ✅ | `5.3.5` | requirement | — |
| ✅ | `5.4.2` | requirement | — |
| ❌ | `5.4.2i` | requirement | does not compile |
| ⚠️ | `5.7.2` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `5.7.4` | requirement | — |
| ⚠️ | `5.8.1` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { emergencyCallActivation := x.emergencyCallActivation, incomingEmergencyCall := x.incomingEmer |
| ✅ | `7.2.1.2` | requirement | — |
| ✅ | `7.2.2.2` | requirement | — |
| ✅ | `7.2.2.3` | requirement | — |
| ✅ | `7.2.2.9` | requirement | — |
| ⚠️ | `7.2.2.12` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { visualIndication := x.emergencyButtonPushed, audibleIndication := x.emergencyButtonPushed } ` |
| ✅ | `7.2.2.14` | requirement | — |
| ✅ | `7.2.2.22` | requirement | — |
| ✅ | `7.2.2.23` | requirement | — |
| ⚠️ | `7.2.2.24` | requirement | compiles, but the generation loop's own checks failed: L0.5: The example gives `Spec.pre` and `Spec.post` different input records. Use exactly the same input record in both. |
| ❌ | `7.2.3.1` | requirement | does not compile |
| ⚠️ | `7.2.3.4` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `7.2.3.9` | requirement | — |
| ✅ | `7.2.3.9i` | requirement | — |
| ⚠️ | `7.2.3.10` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ❌ | `7.2.3.11` | requirement | `post` fixes `o.numbers` elsewhere, so `o.numbers.length = i.numbers.length - 1 → ∃ fn ∈ o.numbers, fn.number = i.numbers.length ∧ fn.details = "Old details"` only says `(i.numbers).length = i.numbers.length - 1 → ∃ fn ∈ (i.numbers), fn.number = i.numbers.length ∧ fn.details = "Old details"` about the input, and `pre` does not ensure that: no implementation can make it true. If the requirement assumes it, add it to `pre`; if the output should differ from the input (e.g. keep only the elements that satisfy it), change the condition that fixes `o.numbers`. |
| ⚠️ | `7.2.3.12` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `7.2.3.13` | requirement | — |
| ✅ | `7.3.7` | requirement | — |
| ⚠️ | `7.3.9` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `7.4.4.1` | requirement | — |
| ✅ | `9.2.1.1` | requirement | — |
| ✅ | `9.2.1.2` | requirement | — |
| ✅ | `9.2.2.2` | requirement | — |
| ✅ | `9.2.3.2` | requirement | — |
| ✅ | `9.5.1` | requirement | — |
| ✅ | `10.2.1` | requirement | — |
| ✅ | `10.4.1` | requirement | — |
| ✅ | `10.4.2` | requirement | — |
| ✅ | `10.4.4` | requirement | — |
| ✅ | `11.2.1.2` | requirement | — |
| ✅ | `11.2.1.9` | requirement | — |
| ✅ | `11.2.1.10` | requirement | — |
| ⚠️ | `11.2.2.1` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `11.2.2.3` | requirement | — |
| ✅ | `11.3.2.3` | requirement | — |
| ✅ | `11.3.3.3` | requirement | — |
| ⚠️ | `11.3.3.5` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { userIndication := x.userIndication, succeeded := false } ``` So code verified against this sp |
| ✅ | `11.4.2` | requirement | — |
| ✅ | `11.4.4` | requirement | — |
| ✅ | `12.2.1` | requirement | — |
| ✅ | `12.2.3` | requirement | — |
| ❌ | `12.3.1` | requirement | does not compile |
| ✅ | `12.3.2` | requirement | — |
| ✅ | `13.1.6` | requirement | — |
| ✅ | `13.1.7` | requirement | — |
| ⚠️ | `13.2.2.3` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ❌ | `13.2.2.3ii` | requirement | does not compile |
| ❌ | `13.2.2.4` | requirement | does not compile |
| ✅ | `13.2.3.3` | requirement | — |
| ✅ | `13.3.1` | requirement | — |
| ⚠️ | `13.3.2` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `13.4.2` | requirement | — |
| ✅ | `13.4.3` | requirement | — |
| ❌ | `13.4.4` | requirement | does not compile |
| ❌ | `13.4.5` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { timeEstablishment := 120, timeClearDown := 150, functionalNumber := "12345", trainNumber := none, engineNumber := some "67890" } ∧ ¬ Spec.post { timeEstablishment := 120, timeClearDown := 150, functionalNumber := "12345", trainNumber := none, engineNumber := some "67890" } { timeEstablishment := 120, timeClearDown := 150, functionalNumber := "12345", trainNumber := none, engineNumber := some "67890" } := by unfold Spec; decide; `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ⚠️ | `13.4.6` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ❌ | `13.4.7` | requirement | does not compile |
| ✅ | `13.4.8` | requirement | — |
| ✅ | `14.2.4` | requirement | — |
| ⚠️ | `14.2.5` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `14.2.8` | requirement | — |
| ❌ | `14.2.11` | requirement | does not compile |
| ✅ | `14.2.12` | requirement | — |
| ⚠️ | `14.2.13` | requirement | compiles, but the generation loop's own checks failed: L0.5: `post` is too weak. The harness found this implementation, made only of copied input fields and fixed values, and Lean proved that it satisfies your spec: ```lean def Trivial (x : Input) : Output := { shuntingGroup := x.shuntingGroup, emergencyCall := x.emergencyCall } ``` So code verified aga |
