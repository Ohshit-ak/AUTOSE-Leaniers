import ContractForge
open ContractForge

-- 1.4/S3: Expandable with unique codes, the owners can purchase to expand the inventory.

-- L0 spec

structure Code where
  value : Nat
  unique : Bool
  deriving DecidableEq, Repr

structure Input where
  inventory : List Code
  purchase  : Nat
  deriving DecidableEq, Repr

structure Output where
  inventory : List Code
  expanded  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.purchase > 0
  post := fun i o => (o.expanded = true ↔
    ∃ v ∈ i.inventory, v.unique = true ∧ v.value = i.purchase) ∧
    o.inventory.length = i.inventory.length + 1

example : Spec.pre { inventory := [{ value := 1, unique := true },
                                     { value := 2, unique := false }],
                     purchase := 1 } ∧
          Spec.post { inventory := [{ value := 1, unique := true },
                                     { value := 2, unique := false }],
                      purchase := 1 }
                    { expanded := true, inventory := [{ value := 1, unique := true },
                                                      { value := 2, unique := false },
                                                      { value := 1, unique := true }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { inventory := x.inventory ++ [{ value := x.purchase, unique := true }],
    expanded := decide (∃ v ∈ x.inventory, v.unique = true ∧ v.value = x.purchase) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
