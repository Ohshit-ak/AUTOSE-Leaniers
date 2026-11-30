import ContractForge
open ContractForge

-- 3.19.2/R31: Global hot key cannot be changed

-- L0 spec

structure Input where
  hotKey : String
  deriving DecidableEq, Repr

structure Output where
  hotKey : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.hotKey = "Ctrl+G"
  post := fun i o => o.hotKey = "Ctrl+G"

example : Spec.pre { hotKey := "Ctrl+G" } ∧
          Spec.post { hotKey := "Ctrl+G" } { hotKey := "Ctrl+G" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { hotKey := "Ctrl+G" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
