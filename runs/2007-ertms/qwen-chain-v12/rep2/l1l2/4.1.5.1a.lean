import ContractForge
open ContractForge

-- 4.1.5.1a: Transferring to Full Supervision shall occur automatically when a movement authority and all other necessary information is received through track-to-train transmission.

-- L0 spec

structure MovementAuthority where
  valid : Bool
  deriving DecidableEq, Repr

structure OtherInfo where
  present : Bool
  deriving DecidableEq, Repr

structure Input where
  movementAuthority : MovementAuthority
  otherInfo         : OtherInfo
  deriving DecidableEq, Repr

structure Output where
  inFullSupervision : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.movementAuthority.valid = true ∧ i.otherInfo.present = true
  post := fun i o => o.inFullSupervision = true

example : Spec.pre { movementAuthority := { valid := true },
                     otherInfo := { present := true } } ∧
          Spec.post { movementAuthority := { valid := true },
                      otherInfo := { present := true } }
                    { inFullSupervision := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { inFullSupervision := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
