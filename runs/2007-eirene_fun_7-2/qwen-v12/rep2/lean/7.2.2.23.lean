import ContractForge
open ContractForge

-- 7.2.2.23: 7.2.2.23 Reception of this call shall proceed as for a standard group or broadcast call except that a distinctive audible and visual indication shall be provided. (M) Terminate calls
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  type : String
  duration : Nat
  deriving DecidableEq, Repr

structure Input where
  callType : String
  duration : Nat
  isOperationalRadio : Bool
  deriving DecidableEq, Repr

structure Output where
  terminated : Bool
  indication : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isOperationalRadio = true
  post := fun i o => (o.terminated = true ↔ i.callType = "standard group" ∨ i.callType = "broadcast") ∧
                     (o.indication = true ↔ i.callType = "standard group" ∨ i.callType = "broadcast")

example : Spec.pre { callType := "standard group", duration := 5, isOperationalRadio := true } ∧
          Spec.post { callType := "standard group", duration := 5, isOperationalRadio := true }
                    { terminated := true, indication := true } := by
  unfold Spec; decide
