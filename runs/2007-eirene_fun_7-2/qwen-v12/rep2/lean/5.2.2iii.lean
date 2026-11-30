import ContractForge
open ContractForge

-- 5.2.2iii: 5.2.2iii Replacing the handset either: (M) cancels the call; or transfers the call to the loudspeaker at the initial volume.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  handsetState : String
  callStatus   : String
  volumeLevel  : Nat
  deriving DecidableEq, Repr

structure Output where
  handsetState : String
  callStatus   : String
  volumeLevel  : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.handsetState ∈ ["active", "inactive"] ∧
                   i.callStatus ∈ ["calling", "receiving"]
  post := fun i o => (o.handsetState = "inactive" ↔ i.handsetState = "active") ∧
                     (o.callStatus = "calling" ↔ i.callStatus = "receiving") ∧
                     (o.callStatus = "receiving" ↔ i.callStatus = "calling") ∧
                     (o.volumeLevel = i.volumeLevel ↔ i.handsetState = "active") ∧
                     (o.volumeLevel = 0 ↔ i.handsetState = "inactive")

example : Spec.pre { handsetState := "active", callStatus := "receiving", volumeLevel := 5 } ∧
          Spec.post { handsetState := "active", callStatus := "receiving", volumeLevel := 5 }
                    { handsetState := "inactive", callStatus := "calling", volumeLevel := 5 } := by
  unfold Spec; decide
