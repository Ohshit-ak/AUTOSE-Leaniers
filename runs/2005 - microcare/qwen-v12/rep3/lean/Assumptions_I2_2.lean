import ContractForge
open ContractForge

-- Assumptions/I2#2: The user will not alter any information about treatment, which is populating from the system
-- compiles: True · rejects_bad_example: None · checked: True

structure Treatment where
  name   : String
  details: String
  deriving DecidableEq, Repr

structure Input where
  treatments : List Treatment
  deriving DecidableEq, Repr

structure Output where
  treatments : List Treatment
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.treatments = i.treatments

example : Spec.pre { treatments := [{ name := "Treatment1", details := "Details1" },
                                     { name := "Treatment2", details := "Details2" }] } ∧
          Spec.post { treatments := [{ name := "Treatment1", details := "Details1" },
                                      { name := "Treatment2", details := "Details2" }] }
                     { treatments := [{ name := "Treatment1", details := "Details1" },
                                      { name := "Treatment2", details := "Details2" }] } := by
  unfold Spec; decide
