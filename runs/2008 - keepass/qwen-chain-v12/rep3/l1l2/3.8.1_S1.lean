import ContractForge
open ContractForge

-- 3.8.1/S1: When a user wants to delete an existing group/subgroup he can do this by selecting Delete group/subgroup from the edit menu.

-- L0 spec

structure Group where
  name : String
  deriving DecidableEq, Repr

structure Input where
  groups : List Group
  selected : String
  deriving DecidableEq, Repr

structure Output where
  groups : List Group
  succeeded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selected ≠ ""
  post := fun i o => (o.succeeded = true ↔
    ∃ g ∈ i.groups, g.name = i.selected) ∧
    o.groups = i.groups.filter (fun g => g.name ≠ i.selected)

example : Spec.pre { groups := [{ name := "Group1" }, { name := "Group2" }],
                     selected := "Group1" } ∧
          Spec.post { groups := [{ name := "Group1" }, { name := "Group2" }],
                      selected := "Group1" }
                    { groups := [{ name := "Group2" }], succeeded := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { groups := x.groups.filter (fun g => g.name ≠ x.selected),
    succeeded := decide (∃ g ∈ x.groups, g.name = x.selected) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
