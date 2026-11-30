import ContractForge
open ContractForge

-- 3.11.1/S2: This can be done by selecting view/edit entry.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  entryId : Nat
  description : String
  modified : Bool
  deriving DecidableEq, Repr

structure Output where
  entryId : Nat
  description : String
  modified : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.entryId ≠ 0
  post := fun i o => o.modified = true ∧
                     (o.description = i.description ↔ o.modified = false) ∧
                     o.entryId = i.entryId

example : Spec.pre { entryId := 1, description := "Initial description", modified := false } ∧
          Spec.post { entryId := 1, description := "Initial description", modified := false }
                    { entryId := 1, description := "Modified description", modified := true } := by
  unfold Spec; decide
