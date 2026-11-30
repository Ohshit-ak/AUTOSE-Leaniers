import ContractForge
open ContractForge

-- 3.3.1/S2: But when it is time for the database to close or during his working on the database, he can save the changes made.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  databaseOpen : Bool
  changesSaved : Bool
  deriving DecidableEq, Repr

structure Output where
  databaseOpen : Bool
  changesSaved : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.databaseOpen = true
  post := fun i o => o.databaseOpen = i.databaseOpen ∧
                     o.changesSaved = i.changesSaved ∨
                     (i.databaseOpen = true ∧ o.databaseOpen = true)

example : Spec.pre { databaseOpen := true, changesSaved := false } ∧
          Spec.post { databaseOpen := true, changesSaved := false }
                    { databaseOpen := true, changesSaved := true } := by
  unfold Spec; decide
