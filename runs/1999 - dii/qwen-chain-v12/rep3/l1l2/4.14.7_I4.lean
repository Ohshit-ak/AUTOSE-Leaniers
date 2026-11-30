import ContractForge
open ContractForge

-- 4.14.7/I4: COE Chief Engineer's Role. The COE Chief Engineer will approve a single Point of Contact (POC) for a COI to manage the tags within that COI. The COE Chief Engineer will reserve ultimate authority to mediate any unresolved disputes within all COIs.

-- L0 spec

structure Input where
  poc : String
  deriving DecidableEq, Repr

structure Output where
  approved : Bool
  disputes : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.approved = true ↔ i.poc ≠ "" ∧
                     o.disputes = 0

example : Spec.pre { poc := "alice" } ∧
          Spec.post { poc := "alice" }
                    { approved := true, disputes := 0 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { approved := decide (x.poc ≠ ""), disputes := 0 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
