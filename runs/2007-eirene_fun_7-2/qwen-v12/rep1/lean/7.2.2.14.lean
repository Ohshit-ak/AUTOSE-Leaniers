import ContractForge
open ContractForge

-- 7.2.2.14: 7.2.2.14 Where available, the functional identity of the calling party shall be displayed. (M) Receive incoming group or broadcast voice call
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  callerIdentity : String
  callingParty   : Option String
  deriving DecidableEq, Repr

structure Output where
  callerIdentity : String
  callerName     : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callingParty ≠ none
  post := fun i o => o.callerName = i.callingParty.getD i.callerIdentity

example : Spec.pre { callerIdentity := "John Doe", callingParty := some "Alice" } ∧
          Spec.post { callerIdentity := "John Doe", callingParty := some "Alice" }
                    { callerIdentity := "John Doe", callerName := some "Alice" } := by
  unfold Spec; decide
