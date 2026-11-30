import ContractForge
open ContractForge

-- 3.2.4.9/S3: Validation values (e.g. certified "Yes/No" statements) should only be applied to networks where sufficient context specific data is available in order to approve this value.
-- compiles: True · rejects_bad_example: None · checked: True

structure Network where
  contextDataAvailable : Bool
  validationValue      : Option Bool
  deriving DecidableEq, Repr

structure Input where
  network : Network
  deriving DecidableEq, Repr

structure Output where
  validationValue : Option Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.network.contextDataAvailable
  post := fun i o => o.validationValue = i.network.validationValue

example : Spec.pre { network := { contextDataAvailable := true, validationValue := some true } } ∧
          Spec.post { network := { contextDataAvailable := true, validationValue := some true } }
                    { validationValue := some true } := by
  unfold Spec; decide
