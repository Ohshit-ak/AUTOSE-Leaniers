import ContractForge
open ContractForge

-- Design Constraints/I1: The voucher will be created ONLY by the authorized person.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  createdBy : String
  authorized : Bool
  deriving DecidableEq, Repr

structure Output where
  createdBy : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.authorized
  post := fun i o => o.createdBy = i.createdBy

example : Spec.pre { createdBy := "Alice", authorized := true } ∧
          Spec.post { createdBy := "Alice", authorized := true }
                    { createdBy := "Alice" } := by
  unfold Spec; decide
