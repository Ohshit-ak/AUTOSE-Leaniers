import ContractForge
open ContractForge

-- 3.10.1/S1: The user can add a new entry on the database by clicking add entry on the main menu.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  entry : String
  deriving DecidableEq, Repr

structure Output where
  added : Bool
  entry : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.entry ≠ ""
  post := fun i o => o.added = true ∧
                     (o.added = false → i.entry = o.entry)

example : Spec.pre { entry := "New entry" } ∧
          Spec.post { entry := "New entry" }
                    { added := true, entry := "New entry" } := by
  unfold Spec; decide
