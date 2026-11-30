import ContractForge
open ContractForge

-- Assumptions/I2#2: The user will not alter any information about treatment, which is populating from the system
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  treatment : String
  deriving DecidableEq, Repr

structure Output where
  treatment : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.treatment = i.treatment

example : Spec.pre { treatment := "chemotherapy" } ∧
          Spec.post { treatment := "chemotherapy" } { treatment := "chemotherapy" } := by
  unfold Spec; decide
