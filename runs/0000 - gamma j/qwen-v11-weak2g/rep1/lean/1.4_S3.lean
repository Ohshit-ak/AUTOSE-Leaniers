import ContractForge
open ContractForge

-- 1.4/S3: Expandable with unique codes, the owners can purchase to expand the inventory.
-- compiles: True · rejects_bad_example: True · checked: True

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
