import ContractForge
open ContractForge

-- 3.3.1/S2: But when it is time for the database to close or during his working on the database, he can save the changes made.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  changes : List String
  closed  : Bool
  deriving DecidableEq, Repr

structure Output where
  changesSaved : Bool
  closed        : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.closed = false
  post := fun i o => (o.changesSaved = true ↔ i.changes.length > 0) ∧
                     o.closed = i.closed

example : Spec.pre { changes := ["change1", "change2"], closed := false } ∧
          Spec.post { changes := ["change1", "change2"], closed := false }
                     { changesSaved := true, closed := false } := by
  unfold Spec; decide
