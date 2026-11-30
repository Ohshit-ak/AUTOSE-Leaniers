import ContractForge
open ContractForge

-- 1.4/S3: Expandable with unique codes, the owners can purchase to expand the inventory.
-- compiles: True · rejects_bad_example: None · checked: True

structure ItemCode where
  code : String
  unique : Bool
  deriving DecidableEq, Repr

structure Input where
  inventory : List ItemCode
  purchase  : ItemCode
  deriving DecidableEq, Repr

structure Output where
  expanded : Bool
  newCode  : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.purchase.unique
  post := fun i o => (o.expanded = true ↔
    ∃ c ∈ i.inventory, c.code = i.purchase.code) ∧
    (o.expanded = false → o.newCode = none)

example : Spec.pre { inventory := [{ code := "A1", unique := true },
                                    { code := "A2", unique := false }],
                     purchase := { code := "A1", unique := true } } ∧
          Spec.post { inventory := [{ code := "A1", unique := true },
                                    { code := "A2", unique := false }],
                      purchase := { code := "A1", unique := true } }
                    { expanded := true, newCode := none } := by
  unfold Spec; decide
