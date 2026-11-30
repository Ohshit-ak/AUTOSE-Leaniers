import ContractForge
open ContractForge

-- 5.2.2ii: 5.2.2ii Picking up the handset shall transfer the communication to the handset and reduce the loudspeaker volume to its minimum level. (M)

-- L0 spec

structure Input where
  handsetPickedUp : Bool
  loudspeakerVolume : Nat
  deriving DecidableEq, Repr

structure Output where
  communicationTransferred : Bool
  loudspeakerVolume : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.handsetPickedUp = true
  post := fun i o => o.communicationTransferred = true ∧
                     (o.loudspeakerVolume = 0 ↔ i.loudspeakerVolume > 0)

example : Spec.pre { handsetPickedUp := true, loudspeakerVolume := 5 } ∧
          Spec.post { handsetPickedUp := true, loudspeakerVolume := 5 }
                    { communicationTransferred := true, loudspeakerVolume := 0 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { communicationTransferred := true,
    loudspeakerVolume := if x.loudspeakerVolume > 0 then 0 else x.loudspeakerVolume }
