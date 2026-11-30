# L0.5 report — 2007-eirene_fun_7-2.xml (qwen)

Compiles: 120/129 · rejects a bad example: 86 · ✅ pass 87 · ⚠️ flagged 25 · ❌ fail 17

| | Entry | Kind | Reasons |
|---|---|---|---|
| ✅ | `2.3.4` | requirement | — |
| ⚠️ | `2.3.12` | requirement | compiles, but the generation loop's own checks failed: L0.5: The example gives `Spec.pre` and `Spec.post` different input records. Use exactly the same input record in both. |
| ✅ | `2.4.5` | requirement | — |
| ✅ | `3.2.2` | requirement | — |
| ✅ | `3.4.4` | requirement | — |
| ✅ | `3.5.1` | requirement | — |
| ✅ | `3.5.8` | requirement | — |
| ✅ | `4.1.2` | requirement | — |
| ✅ | `5.2.2ii` | requirement | — |
| ❌ | `5.2.2iii` | requirement | does not compile |
| ✅ | `5.2.2v` | requirement | — |
| ⚠️ | `5.2.2.3i` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `5.2.2.7` | requirement | — |
| ⚠️ | `5.2.2.15` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `5.2.2.17` | requirement | — |
| ✅ | `5.2.2.19` | requirement | — |
| ⚠️ | `5.2.2.20` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `5.2.2.24` | requirement | — |
| ✅ | `5.2.2.30` | requirement | — |
| ✅ | `5.2.2.31` | requirement | — |
| ❌ | `5.2.2.37` | requirement | does not compile |
| ✅ | `5.2.2.42` | requirement | — |
| ✅ | `5.2.2.46` | requirement | — |
| ✅ | `5.2.2.47` | requirement | — |
| ❌ | `5.2.2.55` | requirement | `post` accepted every changed output we tried (each field of the example output changed in turn), so it does not constrain the output |
| ✅ | `5.2.2.57` | requirement | — |
| ✅ | `5.2.2.58` | requirement | — |
| ⚠️ | `5.2.2.59` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ⚠️ | `5.2.2.60` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ❌ | `5.2.2.61` | requirement | does not compile |
| ✅ | `5.2.2.62` | requirement | — |
| ⚠️ | `5.2.2.74` | requirement | compiles, but the generation loop's own checks failed: L0.5: The example gives `Spec.pre` and `Spec.post` different input records. Use exactly the same input record in both. |
| ⚠️ | `5.2.3.4` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ❌ | `5.2.3.8` | requirement | `post` accepted every changed output we tried (each field of the example output changed in turn), so it does not constrain the output |
| ✅ | `5.2.3.9` | requirement | — |
| ✅ | `5.2.3.12` | requirement | — |
| ✅ | `5.2.3.13` | requirement | — |
| ✅ | `5.2.3.17` | requirement | — |
| ✅ | `5.2.3.25` | requirement | — |
| ✅ | `5.2.3.25i` | requirement | — |
| ❌ | `5.2.3.25iii` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { directedNetworkSelection := true, ongoingVoiceCalls := true, currentNetworkCoverage := false } ∧ ¬ Spec.post { directedNetworkSelection := true, ongoingVoiceCalls := true, currentNetworkCoverage := false } { audibleIndication := true, visualIndication := true, networkChangeDeferred := false } := by unfold Spec; decide |
| ✅ | `5.2.3.25ix` | requirement | — |
| ✅ | `5.2.3.25x` | requirement | — |
| ✅ | `5.2.3.26` | requirement | — |
| ✅ | `5.2.3.27` | requirement | — |
| ❌ | `5.2.3.28i` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { trainNumber := "12345", isERTMSAvailable := true, isRadioAvailable := true } ∧ ¬ Spec.post { trainNumber := "12345", isERTMSAvailable := true, isRadioAvailable := true } { trainNumber := "12345", transmitted := true } := by unfold Spec; decide |
| ✅ | `5.2.3.29` | requirement | — |
| ✅ | `5.2.3.30` | requirement | — |
| ✅ | `5.2.3.31` | requirement | — |
| ✅ | `5.2.3.32` | requirement | — |
| ⚠️ | `5.2.3.34` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ⚠️ | `5.2.3.35` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `5.2.3.36` | requirement | — |
| ✅ | `5.2.3.37` | requirement | — |
| ✅ | `5.2.3.38` | requirement | — |
| ✅ | `5.2.3.40` | requirement | — |
| ✅ | `5.2.3.41` | requirement | — |
| ❌ | `5.2.4.4` | requirement | does not compile |
| ✅ | `5.3.3` | requirement | — |
| ✅ | `5.3.5` | requirement | — |
| ✅ | `5.4.2` | requirement | — |
| ❌ | `5.4.2i` | requirement | does not compile |
| ⚠️ | `5.7.2` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `5.7.4` | requirement | — |
| ✅ | `5.8.1` | requirement | — |
| ✅ | `7.2.1.2` | requirement | — |
| ✅ | `7.2.2.2` | requirement | — |
| ✅ | `7.2.2.3` | requirement | — |
| ✅ | `7.2.2.9` | requirement | — |
| ✅ | `7.2.2.12` | requirement | — |
| ✅ | `7.2.2.14` | requirement | — |
| ✅ | `7.2.2.22` | requirement | — |
| ❌ | `7.2.2.23` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { callType := "operational radio" } ∧ ¬ Spec.post { callType := "operational radio" } { terminated := true, indicationProvided := false } := by unfold Spec; decide |
| ✅ | `7.2.2.24` | requirement | — |
| ❌ | `7.2.3.1` | requirement | does not compile |
| ⚠️ | `7.2.3.4` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `7.2.3.9` | requirement | — |
| ⚠️ | `7.2.3.9i` | requirement | compiles, but the generation loop's own checks failed: L0.5: The example gives `Spec.pre` and `Spec.post` different input records. Use exactly the same input record in both. |
| ⚠️ | `7.2.3.10` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ⚠️ | `7.2.3.11` | requirement | could not test whether `post` rejects anything (no field types to vary) |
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
| ✅ | `11.2.2.1` | requirement | — |
| ⚠️ | `11.2.2.3` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `11.3.2.3` | requirement | — |
| ✅ | `11.3.3.3` | requirement | — |
| ✅ | `11.3.3.5` | requirement | — |
| ✅ | `11.4.2` | requirement | — |
| ✅ | `11.4.4` | requirement | — |
| ❌ | `12.2.1` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { sender := "1234567890", receiver := "1234567890", content := "Test message" } ∧ ¬ Spec.post { sender := "1234567890", receiver := "1234567890", content := "Test message" } { success := true, message := "Text message sent successfully." } := by unfold Spec; decide |
| ✅ | `12.2.3` | requirement | — |
| ✅ | `12.3.1` | requirement | — |
| ✅ | `12.3.2` | requirement | — |
| ❌ | `13.1.6` | requirement | `post` accepted every changed output we tried (each field of the example output changed in turn), so it does not constrain the output |
| ✅ | `13.1.7` | requirement | — |
| ⚠️ | `13.2.2.3` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ⚠️ | `13.2.2.3ii` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ⚠️ | `13.2.2.4` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `13.2.3.3` | requirement | — |
| ✅ | `13.3.1` | requirement | — |
| ⚠️ | `13.3.2` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `13.4.2` | requirement | — |
| ✅ | `13.4.3` | requirement | — |
| ⚠️ | `13.4.4` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ❌ | `13.4.5` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { timeEstablishment := 120, timeClearDown := 300, functionalNumber := "123456", trainNumber := none, engineNumber := some "7890" } ∧ ¬ Spec.post { timeEstablishment := 120, timeClearDown := 300, functionalNumber := "123456", trainNumber := none, engineNumber := some "7890" } { timeEstablishment := 120, timeClearDown := 300, functionalNumber := "123456", trainNumber := none, engineNumber := some "7890" } := by unfold Spec; decide; `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ⚠️ | `13.4.6` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ❌ | `13.4.7` | requirement | does not compile |
| ✅ | `13.4.8` | requirement | — |
| ✅ | `14.2.4` | requirement | — |
| ⚠️ | `14.2.5` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `14.2.8` | requirement | — |
| ❌ | `14.2.11` | requirement | does not compile |
| ✅ | `14.2.12` | requirement | — |
| ❌ | `14.2.13` | requirement | does not compile |
