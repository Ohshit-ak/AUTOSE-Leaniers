import ContractForge
open ContractForge

-- 3.2.2/I6: One component receives data unscheduled (Pull)
-- compiles: True · rejects_bad_example: False · checked: False

structure Input where
  data : String
  deriving DecidableEq, Repr

structure Output where
  processed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.processed = true

example : Spec.pre { data := "example" } ∧ Spec.post { data := "example" } { processed := true } := by
  unfold Spec; decide
