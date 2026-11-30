import ContractForge
open ContractForge

-- 5.2.2.47: 5.2.2.47 An audible and visual indication of the incoming call shall be provided when a Cab radio receives a group or broadcast call. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  radioId : Nat
  callType : String
  deriving DecidableEq, Repr

structure Output where
  audible : Bool
  visual : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callType ∈ ["group", "broadcast"]
  post := fun i o => (o.audible = true ↔ i.callType = "group" ∨ i.callType = "broadcast") ∧
                     (o.visual = true ↔ i.callType = "group" ∨ i.callType = "broadcast")

example : Spec.pre { radioId := 1, callType := "group" } ∧
          Spec.post { radioId := 1, callType := "group" }
                    { audible := true, visual := true } := by
  unfold Spec; decide
