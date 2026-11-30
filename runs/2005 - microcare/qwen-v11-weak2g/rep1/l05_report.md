# L0.5 report — 2005 - microcare.xml (qwen)

Compiles: 29/34 · rejects a bad example: 17 · ✅ pass 21 · ⚠️ flagged 5 · ❌ fail 8

| | Entry | Kind | Reasons |
|---|---|---|---|
| ❌ | `2.1.1/I1` | requirement | does not compile |
| ✅ | `2.1.1/I9` | requirement | — |
| ❌ | `2.1.1/I11` | requirement | does not compile |
| ✅ | `2.1.1/I12` | requirement | — |
| ✅ | `2.1.1/I13` | requirement | — |
| ✅ | `1./S2` | requirement | — |
| ✅ | `1./I7` | requirement | — |
| ⚠️ | `1./I11` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `Design Constraints/I1` | requirement | — |
| ❌ | `Design Constraints/I2` | requirement | `post` contains `i.quantity ≥ i.minQuantity`, which never mentions the output `o`: it is a fact about the input that `pre` does not ensure, so no implementation can make it true. If the requirement assumes it, move it to `pre`; otherwise remove it. Every condition of `post` must say something about `o`. |
| ⚠️ | `Design Constraints/I3` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `i/S2` | requirement | — |
| ✅ | `Design Constraints/S2` | requirement | — |
| ✅ | `Design Constraints/S5` | requirement | — |
| ⚠️ | `Design Constraints/I9` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ❌ | `Design Constraints/S3#2` | requirement | does not compile |
| ⚠️ | `iii/I5` | requirement | could not test whether `post` rejects anything (no field types to vary) |
| ✅ | `3./S2` | requirement | — |
| ✅ | `3./I5` | requirement | — |
| ⚠️ | `Design Constraints/S3#4` | requirement | `pre` is `True`, but the requirement states a condition (if / when / only / unless / logged in …) |
| ✅ | `Design Constraints/S15` | requirement | — |
| ❌ | `Design Constraints/S19` | requirement | `post` accepts an output the requirement forbids: example : Spec.pre { previousPayments := [ { amount := 100 }, { amount := 200 } ] } ∧ ¬ Spec.post { previousPayments := [ { amount := 100 }, { amount := 200 } ] } { footer := { amount := 300 } } := by unfold Spec; decide |
| ❌ | `Design Contraints/S3` | requirement | does not compile |
| ❌ | `iv/S3` | requirement | does not compile |
| ✅ | `For Second Follow UP/S1` | requirement | — |
| ✅ | `Design Constraints/S2#6` | requirement | — |
| ✅ | `Design Constraints/I17` | requirement | — |
| ❌ | `Design Constraints/S9#3` | requirement | `post` fixes `o.claims` elsewhere, so `∃ c ∈ o.claims, c.id = i.claimId ∧ c.amount = i.newAmount` only says `∃ c ∈ (i.claims.map (fun c => if c.id = i.claimId then { c with amount := i.newAmount } else c)), c.id = i.claimId ∧ c.amount = i.newAmount` about the input, and `pre` does not ensure that: no implementation can make it true. If the requirement assumes it, add it to `pre`; if the output should differ from the input (e.g. keep only the elements that satisfy it), change the condition that fixes `o.claims`. |
| ✅ | `Assumptions/I5` | requirement | — |
| ✅ | `Assumptions/I2#2` | requirement | — |
| ✅ | `Design Constraints/I1#9` | requirement | — |
| ✅ | `Design Constraints/I2#9` | requirement | — |
| ✅ | `Design Constraints/I3#9` | requirement | — |
| ✅ | `Design Constraints/I4#8` | requirement | — |
