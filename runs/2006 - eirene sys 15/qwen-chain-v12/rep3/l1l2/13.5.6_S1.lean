import ContractForge
open ContractForge

-- 13.5.6/S1: The user information contained in the confirmation message shall be: (M)

-- L0 spec

structure Input where
  confirmationMessage : String
  deriving DecidableEq, Repr

structure Output where
  information : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.confirmationMessage ≠ ""
  post := fun i o => o.information = i.confirmationMessage

example : Spec.pre { confirmationMessage := "Emergency call confirmed. Location: 123 Main St." } ∧
          Spec.post { confirmationMessage := "Emergency call confirmed. Location: 123 Main St." }
                    { information := "Emergency call confirmed. Location: 123 Main St." } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { information := x.confirmationMessage }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
