import ContractForge
open ContractForge

-- 4.1.8.5: The onboard shall be capable to switch to another ETCS status when transmitted from trackside
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  currentStatus : String
  newStatus     : String
  deriving DecidableEq, Repr

structure Output where
  switched     : Bool
  newStatusSet : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentStatus ≠ ""
  post := fun i o => (o.switched = true ∧ o.newStatusSet = true ↔
    i.newStatus = "CTCS2" ∧ i.currentStatus ≠ "CTCS2") ∨
                     (o.switched = false ∧ o.newStatusSet = false)

example : Spec.pre { currentStatus := "CTCS1", newStatus := "CTCS2" } ∧
          Spec.post { currentStatus := "CTCS1", newStatus := "CTCS2" }
                    { switched := true, newStatusSet := true } := by
  unfold Spec; decide
