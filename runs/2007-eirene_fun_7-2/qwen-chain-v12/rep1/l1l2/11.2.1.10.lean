import ContractForge
open ContractForge

-- 11.2.1.10: 11.2.1.10It shall be possible to call EIRENE users by functional numbers from a wide range of terminals (EIRENE and non-EIRENE). Examples include EIRENE mobiles, controller terminals, railway fixed network telephones and public telephones. (All such calls will be subject to any access restrictions see section 10.3.) (M)

-- L0 spec

structure Input where
  functionalNumber : String
  terminalType     : String
  deriving DecidableEq, Repr

structure Output where
  callSuccessful : Bool
  accessDenied   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber ≠ "" ∧ (i.terminalType = "EIRENE" ∨ i.terminalType = "non-EIRENE")
  post := fun i o => (o.callSuccessful = true ↔
    (i.functionalNumber.toList.all Char.isDigit = true ∧
     (i.terminalType = "EIRENE" ∨ i.terminalType = "non-EIRENE") ∧
     (i.terminalType = "EIRENE" →
       (i.terminalType = "EIRENE" ∨ i.terminalType = "EIRENE mobile" ∨
        i.terminalType = "controller terminal" ∨
        i.terminalType = "railway fixed network telephone" ∨
        i.terminalType = "public telephone")))) ∧
    (o.accessDenied = true ↔
      (i.terminalType = "EIRENE" ∨ i.terminalType = "non-EIRENE") ∧
      (i.terminalType = "EIRENE" →
        (i.terminalType = "EIRENE" ∨ i.terminalType = "EIRENE mobile" ∨
         i.terminalType = "controller terminal" ∨
         i.terminalType = "railway fixed network telephone" ∨
         i.terminalType = "public telephone") →
        false))

example : Spec.pre { functionalNumber := "12345678", terminalType := "EIRENE" } ∧
          Spec.post { functionalNumber := "12345678", terminalType := "EIRENE" }
                    { callSuccessful := true, accessDenied := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { callSuccessful := decide ((x.functionalNumber.toList.all Char.isDigit = true ∧
     (x.terminalType = "EIRENE" ∨ x.terminalType = "non-EIRENE") ∧
     (x.terminalType = "EIRENE" →
       (x.terminalType = "EIRENE" ∨ x.terminalType = "EIRENE mobile" ∨
        x.terminalType = "controller terminal" ∨
        x.terminalType = "railway fixed network telephone" ∨
        x.terminalType = "public telephone")))),
    accessDenied := decide ((x.terminalType = "EIRENE" ∨ x.terminalType = "non-EIRENE") ∧
      (x.terminalType = "EIRENE" →
        (x.terminalType = "EIRENE" ∨ x.terminalType = "EIRENE mobile" ∨
         x.terminalType = "controller terminal" ∨
         x.terminalType = "railway fixed network telephone" ∨
         x.terminalType = "public telephone") →
        false)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
