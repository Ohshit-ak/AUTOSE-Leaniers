# L0.5 report — 0000 - cctns.xml (qwen)

Compiles: 14/22 · rejects a bad example: 11 · ✅ pass 12 · ⚠️ flagged 1 · ❌ fail 9

| | Entry | Kind | Reasons |
|---|---|---|---|
| ✅ | `3/registration/S1` | requirement | — |
| ❌ | `4/R2` | requirement | does not compile |
| ✅ | `4/audit-module/R2` | requirement | — |
| ❌ | `4/audit-module/R5` | requirement | does not compile |
| ✅ | `4/audit-module/R6` | requirement | — |
| ✅ | `4/access-module/R6` | requirement | — |
| ❌ | `4/access-module/R10` | requirement | does not compile |
| ⚠️ | `4/ease-of-use/R2` | requirement | could not test whether `post` rejects anything (example not in `Spec.post {…} {…}` form) |
| ✅ | `4/ease-of-use/R7` | requirement | — |
| ✅ | `4/ease-of-use/R8` | requirement | — |
| ❌ | `4/ease-of-use/R9` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { menuContents := ["File", "Edit", "View"], screenLayout := ["Main", "Settings"], functionKeys := ["F1", "F2", "F3"], onScreenColors := ["red", "green", "blue"], fonts := ["Arial", "Times New Roman"], fontSizes := [12, 14] } ∧ ¬ Spec.post { menuContents := ["File", "Edit", "View"], screenLayout := ["Main", "Settings"], functionKeys := ["F1", "F2", "F3"], onScreenColors := ["red", "green", "blue"], fonts := ["Arial", "Times New Roman"], fontSizes := [12, 14] } { menuContents := ["File", "Edit", "View"], screenLayout := ["Main", "Settings"], functionKeys := ["F1", "F2", "F3"], onScreenColors := ["red", "green", "blue"], fonts := ["Arial", "Times New Roman"], fontSizes := [12, 14] } := by unfold Spec; decide |
| ✅ | `4/usability/R8` | requirement | — |
| ✅ | `4/usability/R46` | requirement | — |
| ✅ | `4/system-availability/R4` | requirement | — |
| ✅ | `4/system-availability/R5` | requirement | — |
| ✅ | `4/performance-and-scalability/R2` | requirement | — |
| ❌ | `4/performance-and-scalability/R3` | requirement | does not compile |
| ❌ | `4/performance-and-scalability/R4` | requirement | does not compile |
| ❌ | `5/S6` | requirement | does not compile |
| ✅ | `5/S7` | requirement | — |
| ❌ | `5/system-functionality/R21` | requirement | does not compile |
| ❌ | `5/system-functionality/R24` | requirement | does not compile |
