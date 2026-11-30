import ContractForge
open ContractForge

-- 4.3.1/S8: This way, the Austrian VCD implementation will ensure full pan-European interoperability and will lead to a dynamic situation regarding the legal rule set and its flexibility to adapt to legal and organisational changes.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  legalRules : List String
  deriving DecidableEq, Repr

structure Output where
  legalRules : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.legalRules.Nodup ∧
                 (i.legalRules.all (fun r => r.length > 0)) ∧
                 (List.Pairwise (fun r1 r2 => r1.length ≤ r2.length) i.legalRules)
  post := fun i o => o.legalRules = i.legalRules.filter (fun r => r.length > 0) ∧
                     (List.Pairwise (fun r1 r2 => r1.length ≤ r2.length) o.legalRules)

example : Spec.pre { legalRules := ["rule1", "rule2", "rule3"] } ∧
          Spec.post { legalRules := ["rule1", "rule2", "rule3"] }
                    { legalRules := ["rule1", "rule2", "rule3"] } := by
  unfold Spec; decide
