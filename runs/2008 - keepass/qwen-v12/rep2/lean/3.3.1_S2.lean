import ContractForge
open ContractForge

-- 3.3.1/S2: But when it is time for the database to close or during his working on the database, he can save the changes made.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  changesSaved : Bool
  deriving DecidableEq, Repr

structure Output where
  changesSaved : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.changesSaved = true
  post := fun i o => o.changesSaved = true ∧ o.changesSaved = i.changesSaved

example : Spec.pre { changesSaved := true } ∧
          Spec.post { changesSaved := true } { changesSaved := true } := by
  unfold Spec; decide
