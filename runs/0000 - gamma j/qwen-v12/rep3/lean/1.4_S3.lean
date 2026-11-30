import ContractForge
open ContractForge

-- 1.4/S3: Expandable with unique codes, the owners can purchase to expand the inventory.
-- compiles: False · rejects_bad_example: None · checked: False

structure Code where
  unique : Bool
  deriving DecidableEq, Repr

structure Input where
  inventory : List Nat
  codes     : List Code
  deriving DecidableEq, Repr

structure Output where
  expandedInventory : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.codes.all (fun c => c.unique)
  post := fun i o => o.expandedInventory = i.inventory ++ (i.codes.filter (fun c => c.unique).map (fun c => 1))

example : Spec.pre { inventory := [10, 20], codes := [{ unique := true }, { unique := false }] } ∧
          Spec.post { inventory := [10, 20], codes := [{ unique := true }, { unique := false }] }
                     { expandedInventory := [10, 20, 1] } := by
  unfold Spec; decide
