import ContractForge
open ContractForge

-- 3.3.1/S2: But when it is time for the database to close or during his working on the database, he can save the changes made.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  changes : List String
  isOpen  : Bool
  deriving DecidableEq, Repr

structure Output where
  changesSaved : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isOpen
  post := fun i o => o.changesSaved = true ↔
    (i.changes.length > 0 ∧
     (i.isOpen →
      -- Assume changes are saved successfully when the database is open
      ∃ savedChanges ∈ i.changes, savedChanges ≠ ""))

example : Spec.pre { changes := ["change1", "change2"], isOpen := true } ∧
         Spec.post { changes := ["change1", "change2"], isOpen := true }
                    { changesSaved := true } := by
  unfold Spec; decide
