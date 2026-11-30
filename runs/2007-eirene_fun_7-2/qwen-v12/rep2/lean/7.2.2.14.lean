import ContractForge
open ContractForge

-- 7.2.2.14: 7.2.2.14 Where available, the functional identity of the calling party shall be displayed. (M) Receive incoming group or broadcast voice call
-- compiles: True · rejects_bad_example: None · checked: True

structure Call where
  callerId : String
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  deriving DecidableEq, Repr

structure Output where
  callerId : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.calls ≠ []
  post := fun i o => 
    ∃ c ∈ i.calls, o.callerId = c.callerId

example : Spec.pre { calls := [{ callerId := "Alice" }] } ∧
          Spec.post { calls := [{ callerId := "Alice" }] }
                    { callerId := "Alice" } := by
  unfold Spec; decide
