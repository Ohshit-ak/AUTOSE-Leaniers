import ContractForge
open ContractForge

-- 3.2.2/I5: One component sends data unscheduled to another one (Push)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  data : String
  deriving DecidableEq, Repr

structure Output where
  received : Bool
  dataSent : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.received = true ∧
                     (o.dataSent = i.data ↔ false)

example : Spec.pre { data := "test" } ∧ Spec.post { data := "test" } { received := true, dataSent := "" } := by
  unfold Spec; decide
