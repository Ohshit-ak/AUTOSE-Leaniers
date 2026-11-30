import ContractForge
open ContractForge

-- 14.6.1/S1: Users shall be prevented from joining a dedicated shunting group by the EIRENE terminal application unless a valid functional number for the group has been successfully registered to the GSM-R network by their terminal.

-- L0 spec

structure Input where
  functionalNumber : String
  shuntingGroup    : String
  registered       : Bool
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.registered
  post := fun i o => o.accepted = true ↔
    (i.registered = true ∧ i.functionalNumber ≠ "" ∧ i.shuntingGroup ≠ "")

example : Spec.pre { functionalNumber := "123456", shuntingGroup := "A1", registered := true } ∧
          Spec.post { functionalNumber := "123456", shuntingGroup := "A1", registered := true }
                    { accepted := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accepted := decide ((x.registered = true ∧ x.functionalNumber ≠ "" ∧ x.shuntingGroup ≠ "")) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
