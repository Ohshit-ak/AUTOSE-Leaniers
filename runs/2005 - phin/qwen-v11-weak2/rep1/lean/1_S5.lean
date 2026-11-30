import ContractForge
open ContractForge

-- 1/S5: The application should also allow for new objects to be defined and created during the course of an investigation.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  objects : List String
  newObject : String
  deriving DecidableEq, Repr

structure Output where
  objects : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.objects.length = i.objects.length + 1 ∧
                     i.newObject ∈ o.objects

example : Spec.pre { objects := ["obj1", "obj2"], newObject := "obj3" } ∧
          Spec.post { objects := ["obj1", "obj2"], newObject := "obj3" }
                    { objects := ["obj1", "obj2", "obj3"] } := by
  unfold Spec; decide
