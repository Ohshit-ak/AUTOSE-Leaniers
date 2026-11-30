import ContractForge
open ContractForge

-- 3.2.2/I6: One component receives data unscheduled (Pull)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  data : String
  deriving DecidableEq, Repr

structure Output where
  processed : Bool
  data      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.processed = true ∧
                     (o.data = i.data ↔ false)

example : Spec.pre { data := "example" } ∧ Spec.post { data := "example" } { processed := true, data := "" } := by
  unfold Spec; decide
