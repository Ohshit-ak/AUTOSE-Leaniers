import ContractForge
open ContractForge

-- 4.8.10.1: It shall be possible to send information regarding the inhibition of the following different types of brake: Regenerative brake Eddy current brake Magnetic shoe brake

-- L0 spec

structure Input where
  brakeType : String
  deriving DecidableEq, Repr

structure Output where
  inhibited : Bool
  message   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.brakeType = "Regenerative brake" ∨
                   i.brakeType = "Eddy current brake" ∨
                   i.brakeType = "Magnetic shoe brake"
  post := fun i o => o.inhibited = true ↔
                      (i.brakeType = "Regenerative brake" ∨
                       i.brakeType = "Eddy current brake" ∨
                       i.brakeType = "Magnetic shoe brake") ∧
                      o.message = "Brake inhibition sent."

example : Spec.pre { brakeType := "Regenerative brake" } ∧
          Spec.post { brakeType := "Regenerative brake" }
                     { inhibited := true, message := "Brake inhibition sent." } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { inhibited := true, message := "Brake inhibition sent." }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
