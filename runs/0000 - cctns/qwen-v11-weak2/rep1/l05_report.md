# L0.5 report — 0000 - cctns.xml (qwen)

Compiles: 16/22 · rejects a bad example: 11 · ✅ pass 12 · ⚠️ flagged 2 · ❌ fail 8

| | Entry | Kind | Reasons |
|---|---|---|---|
| ✅ | `3/registration/S1` | requirement | — |
| ✅ | `4/R2` | requirement | — |
| ❌ | `4/audit-module/R2` | requirement | does not compile |
| ✅ | `4/audit-module/R5` | requirement | — |
| ✅ | `4/audit-module/R6` | requirement | — |
| ❌ | `4/access-module/R6` | requirement | does not compile |
| ❌ | `4/access-module/R10` | requirement | does not compile |
| ⚠️ | `4/ease-of-use/R2` | requirement | could not test whether `post` rejects anything (example not in `Spec.post {…} {…}` form) |
| ✅ | `4/ease-of-use/R7` | requirement | — |
| ✅ | `4/ease-of-use/R8` | requirement | — |
| ✅ | `4/ease-of-use/R9` | requirement | — |
| ✅ | `4/usability/R8` | requirement | — |
| ❌ | `4/usability/R46` | requirement | does not compile |
| ✅ | `4/system-availability/R4` | requirement | — |
| ❌ | `4/system-availability/R5` | requirement | `i.failedAttempts ≥ 0` is always true for a `Nat` and says nothing; state a real condition on it or drop it |
| ❌ | `4/performance-and-scalability/R2` | requirement | does not compile |
| ⚠️ | `4/performance-and-scalability/R3` | requirement | compiles, but the generation loop's own checks failed: L0.5: The example gives `Spec.pre` and `Spec.post` different input records. Use exactly the same input record in both. |
| ❌ | `4/performance-and-scalability/R4` | requirement | `post` fixes `o.caseId` elsewhere, so `∃ c ∈ i.cases, c ≠ o.caseId ∧ (c.length < o.caseId.length ∨ (c.length = o.caseId.length ∧ (c < o.caseId ↔ ∃ j ∈ i.cases, j ≠ c ∧ j < c ∧ (j.length < c.length ∨ (j.length = c.length ∧ j < c)))))` only says `∃ c ∈ i.cases, c ≠ (i.cases.getLastD "") ∧ (c.length < (i.cases.getLastD "").length ∨ (c.length = (i.cases.getLastD "").length ∧ (c < (i.cases.getLastD "") ↔ ∃ j ∈ i.cases, j ≠ c ∧ j < c ∧ (j.length < c.length ∨ (j.length = c.length ∧ j < c)))))` about the input, and `pre` does not ensure that: no implementation can make it true. If the requirement assumes it, add it to `pre`; if the output should differ from the input (e.g. keep only the elements that satisfy it), change the condition that fixes `o.caseId`. |
| ✅ | `5/S6` | requirement | — |
| ✅ | `5/S7` | requirement | — |
| ❌ | `5/system-functionality/R21` | requirement | does not compile |
| ✅ | `5/system-functionality/R24` | requirement | — |
