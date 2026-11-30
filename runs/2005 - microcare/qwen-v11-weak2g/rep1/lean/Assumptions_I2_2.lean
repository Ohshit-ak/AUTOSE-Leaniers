import ContractForge
open ContractForge

-- Assumptions/I2#2: The user will not alter any information about treatment, which is populating from the system
-- compiles: True · rejects_bad_example: True · checked: True

structure Treatment where
  id   : Nat
  name : String
  deriving DecidableEq, Repr

structure Input where
  treatments : List Treatment
  userActions : List String
  deriving DecidableEq, Repr

structure Output where
  updatedTreatments : List Treatment
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.userActions.length = 0
  post := fun i o => o.updatedTreatments = i.treatments

example : Spec.pre { treatments := [{ id := 1, name := "Treatment A" }],
                     userActions := [] } ∧
          Spec.post { treatments := [{ id := 1, name := "Treatment A" }],
                      userActions := [] }
                    { updatedTreatments := [{ id := 1, name := "Treatment A" }] } := by
  unfold Spec; decide
