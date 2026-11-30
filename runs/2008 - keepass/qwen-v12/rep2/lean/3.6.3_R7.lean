import ContractForge
open ContractForge

-- 3.6.3/R7: A name is required in order for the new group/subgroup to be created
-- compiles: True · rejects_bad_example: None · checked: True

structure Group where
  name : String
  deriving DecidableEq, Repr

structure Input where
  name : String
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ ""
  post := fun i o => o.success ↔ i.name ≠ ""

example : Spec.pre { name := "New Group" } ∧
          Spec.post { name := "New Group" } { success := true } := by
  unfold Spec; decide
