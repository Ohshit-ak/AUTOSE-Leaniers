import ContractForge
open ContractForge

-- 4.2.3.6b: The train shall, as a minimum, be supervised to a ceiling speed; the supervised speed shall not be shown on the DMI unless selected by the driver.

-- L0 spec

structure Input where
  ceilingSpeed : Nat
  deriving DecidableEq, Repr

structure Output where
  supervisedSpeed : Nat
  showingOnDMI   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.ceilingSpeed
  post := fun i o => (o.supervisedSpeed ≤ i.ceilingSpeed) ∧
                     (o.showingOnDMI = false → o.supervisedSpeed = i.ceilingSpeed) ∧
                     (o.showingOnDMI = true → o.supervisedSpeed = i.ceilingSpeed ∧ ¬ o.showingOnDMI)

example : Spec.pre { ceilingSpeed := 60 } ∧
          Spec.post { ceilingSpeed := 60 }
                    { supervisedSpeed := 60, showingOnDMI := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single-fallback, success=True)

-- not split (the two-component split failed): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { supervisedSpeed := x.ceilingSpeed, showingOnDMI := false }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
