import ContractForge
open ContractForge

-- 3.11.1/S2: This can be done by selecting view/edit entry.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  description : String
  deriving DecidableEq, Repr

structure Output where
  updatedDescription : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.description ≠ ""
  post := fun i o => o.updatedDescription = i.description

example : Spec.pre { description := "This is a test." } ∧
          Spec.post { description := "This is a test." }
                    { updatedDescription := "This is a test." } := by
  unfold Spec; decide
