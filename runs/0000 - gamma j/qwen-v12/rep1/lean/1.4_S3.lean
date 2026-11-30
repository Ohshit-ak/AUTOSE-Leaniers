import ContractForge
open ContractForge

-- 1.4/S3: Expandable with unique codes, the owners can purchase to expand the inventory.
-- compiles: True · rejects_bad_example: None · checked: True

structure Code where
  value : Nat
  unique : Bool
  deriving DecidableEq, Repr

structure Input where
  inventory : List Code
  newCodes  : List Code
  deriving DecidableEq, Repr

structure Output where
  updatedInventory : List Code
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.newCodes.all (fun c => c.unique)
  post := fun i o => o.updatedInventory = i.inventory ++ i.newCodes

example : Spec.pre { inventory := [{ value := 1, unique := true },
                                    { value := 2, unique := true }],
                     newCodes := [{ value := 3, unique := true },
                                  { value := 4, unique := true }] } ∧
          Spec.post { inventory := [{ value := 1, unique := true },
                                    { value := 2, unique := true }],
                      newCodes := [{ value := 3, unique := true },
                                   { value := 4, unique := true }] }
                    { updatedInventory := [{ value := 1, unique := true },
                                           { value := 2, unique := true },
                                           { value := 3, unique := true },
                                           { value := 4, unique := true }] } := by
  unfold Spec; decide
