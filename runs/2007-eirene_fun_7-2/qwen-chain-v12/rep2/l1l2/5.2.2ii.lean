import ContractForge
open ContractForge

-- 5.2.2ii: 5.2.2ii Picking up the handset shall transfer the communication to the handset and reduce the loudspeaker volume to its minimum level. (M)

-- L0 spec

structure CallState where
  volume : Nat
  deriving DecidableEq, Repr

structure Input where
  handsetPickedUp : Bool
  volume          : Nat
  deriving DecidableEq, Repr

structure Output where
  volume          : Nat
  communicating   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.handsetPickedUp = true
  post := fun i o => o.communicating = true ∧
                     o.volume = 0 ∧
                     o.volume = i.volume.min 0

example : Spec.pre { handsetPickedUp := true, volume := 5 } ∧
          Spec.post { handsetPickedUp := true, volume := 5 }
                    { volume := 0, communicating := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { volume := 0,
    communicating := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
