import ContractForge
open ContractForge

-- 5.2.2iii: 5.2.2iii Replacing the handset either: (M) cancels the call; or transfers the call to the loudspeaker at the initial volume.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  handsetState : String
  initialVolume : Nat
  deriving DecidableEq, Repr

structure Output where
  callStatus : String
  volume     : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.handsetState = "M" ∨ i.handsetState = "T"
  post := fun i o => (o.callStatus = "Cancelled" ↔ i.handsetState = "M") ∧
                     (o.callStatus = "Transferred" ↔ i.handsetState = "T") ∧
                     (o.callStatus = "Cancelled" → o.volume = i.initialVolume) ∧
                     (o.callStatus = "Transferred" → o.volume = i.initialVolume)

example : Spec.pre { handsetState := "M", initialVolume := 5 } ∧
          Spec.post { handsetState := "M", initialVolume := 5 }
                    { callStatus := "Cancelled", volume := 5 } := by
  unfold Spec; decide

example : Spec.pre { handsetState := "T", initialVolume := 5 } ∧
          Spec.post { handsetState := "T", initialVolume := 5 }
                    { callStatus := "Transferred", volume := 5 } := by
  unfold Spec; decide
