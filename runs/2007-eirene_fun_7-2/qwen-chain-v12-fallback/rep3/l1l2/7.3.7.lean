import ContractForge
open ContractForge

-- 7.3.7: 7.3.7 It should be possible for a user to change the battery without the use of tools. (O)

-- L0 spec

structure Battery where
  model : String
  voltage : Nat
  deriving DecidableEq, Repr

structure Input where
  battery : Battery
  hasTools : Bool
  deriving DecidableEq, Repr

structure Output where
  battery : Battery
  hasTools : Bool
  succeeded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.hasTools = false
  post := fun i o => o.succeeded = true ∧
                     o.battery = i.battery ∧
                     o.hasTools = i.hasTools

example : Spec.pre { battery := { model := "A1", voltage := 3 }, hasTools := false } ∧
          Spec.post { battery := { model := "A1", voltage := 3 }, hasTools := false }
                    { battery := { model := "A1", voltage := 3 }, hasTools := false, succeeded := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { battery := x.battery,
    hasTools := x.hasTools,
    succeeded := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
