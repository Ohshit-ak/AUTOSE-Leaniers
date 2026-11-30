import ContractForge
open ContractForge

-- 14.6.1/S1: Users shall be prevented from joining a dedicated shunting group by the EIRENE terminal application unless a valid functional number for the group has been successfully registered to the GSM-R network by their terminal.

-- L0 spec

structure Input where
  terminalId : String
  shuntingGroup : String
  functionalNumber : Option String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber.isSome
  post := fun i o => o.accepted ↔ i.functionalNumber.isSome ∧
                     (i.functionalNumber.getD "") ≠ "" ∧
                     i.shuntingGroup = i.functionalNumber.getD ""

example : Spec.pre { terminalId := "123", shuntingGroup := "A1", functionalNumber := some "1234" } ∧ Spec.post { terminalId := "123", shuntingGroup := "A1", functionalNumber := some "1234" } { accepted := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accepted := decide (x.functionalNumber.isSome ∧
                     (x.functionalNumber.getD "") ≠ "" ∧
                     x.shuntingGroup = x.functionalNumber.getD "") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
