import ContractForge
open ContractForge

-- 9.10.3/S1: Where access to public networks is allowed, this shall be performed by using an Access Code (AC), defined in table 9-13, followed by the international or national number of the called subscriber as defined in [ITU-T 164].

-- L0 spec

structure Input where
  ac : String
  calledNumber : String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  deriving DecidableEq, Repr

-- The access code must be one of the codes defined in table 9-13
def IsAccessCode (ac : String) : Bool :=
  (ac = "AC1" ∨ ac = "AC2" ∨ ac = "AC3" ∨ ac = "AC4" ∨ ac = "AC5")

def Spec : Contract Input Output where
  pre  := fun i => i.ac ≠ "" ∧ i.calledNumber ≠ ""
  post := fun i o => (o.accepted = true ↔ IsAccessCode i.ac ∧
                      i.calledNumber.toList.all Char.isDigit = true)

example : Spec.pre { ac := "AC1", calledNumber := "123456789" } ∧
          Spec.post { ac := "AC1", calledNumber := "123456789" }
                    { accepted := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accepted := decide (IsAccessCode x.ac ∧
                      x.calledNumber.toList.all Char.isDigit = true) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
