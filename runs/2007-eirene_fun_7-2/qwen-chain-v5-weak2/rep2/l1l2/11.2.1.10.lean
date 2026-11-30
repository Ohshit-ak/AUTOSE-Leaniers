import ContractForge
open ContractForge

-- 11.2.1.10: 11.2.1.10It shall be possible to call EIRENE users by functional numbers from a wide range of terminals (EIRENE and non-EIRENE). Examples include EIRENE mobiles, controller terminals, railway fixed network telephones and public telephones. (All such calls will be subject to any access restrictions see section 10.3.) (M)

-- L0 spec

structure Input where
  functionalNumber : String
  callerTerminal   : String
  accessRestricted : Bool
  deriving DecidableEq, Repr

structure Output where
  callSuccessful : Bool
  accessRestricted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber ≠ "" ∧ i.callerTerminal ≠ ""
  post := fun i o => (o.callSuccessful = true ↔
    (i.callerTerminal = "EIRENE" ∨ i.callerTerminal = "non-EIRENE") ∧
    (o.accessRestricted = false ∨ o.accessRestricted = true)) ∧
    o.callSuccessful = true → o.accessRestricted = false ∧
    o.callSuccessful = false ↔ i.accessRestricted = true

example : Spec.pre { functionalNumber := "12345", callerTerminal := "EIRENE", accessRestricted := false } ∧
          Spec.post { functionalNumber := "12345", callerTerminal := "EIRENE", accessRestricted := false }
                    { callSuccessful := true, accessRestricted := false } := by
  unfold Spec; decide

example : Spec.pre { functionalNumber := "12345", callerTerminal := "non-EIRENE", accessRestricted := true } ∧
          Spec.post { functionalNumber := "12345", callerTerminal := "non-EIRENE", accessRestricted := true }
                    { callSuccessful := false, accessRestricted := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { callSuccessful := true, accessRestricted := x.callerTerminal = "EIRENE" ∨ x.callerTerminal = "non-EIRENE", }
