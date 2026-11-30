import ContractForge
open ContractForge

-- 7.3.7: 7.3.7 It should be possible for a user to change the battery without the use of tools. (O)

-- L0 spec

structure Input where
  battery_installed : Bool
  deriving DecidableEq, Repr

structure Output where
  battery_installed : Bool
  tool_used         : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.battery_installed
  post := fun i o => o.battery_installed = i.battery_installed ∧
                     (o.tool_used = false ↔ o.battery_installed = true)

example : Spec.pre { battery_installed := true } ∧
          Spec.post { battery_installed := true }
                     { battery_installed := true, tool_used := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { battery_installed := x.battery_installed,
    tool_used := decide (x.battery_installed = true) = false }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
