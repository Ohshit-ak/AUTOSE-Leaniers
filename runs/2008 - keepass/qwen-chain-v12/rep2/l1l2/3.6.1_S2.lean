import ContractForge
open ContractForge

-- 3.6.1/S2: The user can create a new group or subgroups into an existing group.

-- L0 spec

structure Group where
  name    : String
  parent  : Option Nat
  deriving DecidableEq, Repr

structure Input where
  name    : String
  parent  : Option Nat
  id      : Nat
  deriving DecidableEq, Repr

structure Output where
  name    : String
  parent  : Option Nat
  id      : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ ""
  post := fun i o => o.name = i.name ∧
                     o.parent = i.parent ∧
                     (o.id = i.id + 1)

example : Spec.pre { name := "New Group", parent := none, id := 0 } ∧
          Spec.post { name := "New Group", parent := none, id := 0 }
                    { name := "New Group", parent := none, id := 1 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { name := x.name,
    parent := x.parent,
    id := x.id + 1 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
