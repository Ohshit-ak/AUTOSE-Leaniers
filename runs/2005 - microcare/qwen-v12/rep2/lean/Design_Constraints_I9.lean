import ContractForge
open ContractForge

-- Design Constraints/I9: Delete (deleting will be allowed only if no child records are created)
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  distributorId : Nat
  deriving DecidableEq, Repr

structure Output where
  deleted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.deleted = true ↔
    (i.distributorId = 0 → o.deleted = false) ∧
    (i.distributorId ≠ 0 →
      (∃ a ∈ i.distributorId, a.childRecords = 0) → o.deleted = true)

example : Spec.pre { distributorId := 1 } ∧
          Spec.post { distributorId := 1 }
                    { deleted := true } := by
  unfold Spec; decide
