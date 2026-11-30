import ContractForge
open ContractForge

-- 5.2.2iii: 5.2.2iii Replacing the handset either: (M) cancels the call; or transfers the call to the loudspeaker at the initial volume.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { handsetState := if x.handsetState = "active" then "inactive" else "active",
    callStatus := if x.callStatus = "receiving" then "calling" else if x.callStatus = "calling" then "receiving" else "receiving",
    volumeLevel := if x.handsetState = "active" then x.volumeLevel else if x.handsetState = "inactive" then 0 else x.volumeLevel }
