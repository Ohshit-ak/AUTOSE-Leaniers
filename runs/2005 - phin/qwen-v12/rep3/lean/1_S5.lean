import ContractForge
open ContractForge

-- 1/S5: The application should also allow for new objects to be defined and created during the course of an investigation.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  name   : String
  fields : List String
  deriving DecidableEq, Repr

structure Output where
  name   : String
  fields : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ "" ∧ i.fields.length > 0
  post := fun i o => o.name = i.name ∧ o.fields = i.fields

example : Spec.pre { name := "MyObject", fields := ["field1", "field2"] } ∧
          Spec.post { name := "MyObject", fields := ["field1", "field2"] }
                    { name := "MyObject", fields := ["field1", "field2"] } := by
  unfold Spec; decide
