import ContractForge
open ContractForge

-- 2.2.3/S1: The product must count and display the number of the user' asction.

-- L0 spec

structure Input where
  actions : List String
  count   : Nat
  deriving DecidableEq, Repr

structure Output where
  count : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.actions.Nodup
  post := fun i o => o.count = i.actions.length

example : Spec.pre { actions := ["action1", "action2"], count := 2 } ∧
          Spec.post { actions := ["action1", "action2"], count := 2 }
                    { count := 2 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { count := x.actions.length }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
