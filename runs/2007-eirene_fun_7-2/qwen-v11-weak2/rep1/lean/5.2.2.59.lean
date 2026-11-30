import ContractForge
open ContractForge

-- 5.2.2.59: 5.2.2.59 Automatic confirmation of receipt of Railway emergency calls will be used to provide a means of determining which trains have received a Railway emergency call (see section 13). (I) Terminate calls
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  trainId : Nat
  caller  : String
  content : String
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  trainIds : List Nat
  deriving DecidableEq, Repr

structure Output where
  confirmed : List Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainIds.Nodup
  post := fun i o => 
    (∀ c ∈ o.confirmed, c.trainId ∈ i.trainIds ∧
      ∃ c' ∈ i.calls, c'.trainId = c.trainId ∧ c'.content = "Railway emergency call" ∧
      c'.caller = "Driver" ∧ c'.caller ≠ c.caller) ∧
    o.confirmed.length = i.trainIds.length

example : Spec.pre { calls := [{ trainId := 1, caller := "Driver", content := "Railway emergency call" }, { trainId := 2, caller := "Dispatcher", content := "Routine call" }], trainIds := [] } ∧ Spec.post { calls := [{ trainId := 1, caller := "Driver", content := "Railway emergency call" }, { trainId := 2, caller := "Dispatcher", content := "Routine call" }], trainIds := [] } { confirmed := [] } := by
  unfold Spec; decide
