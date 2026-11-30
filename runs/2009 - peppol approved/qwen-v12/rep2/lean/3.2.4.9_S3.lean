import ContractForge
open ContractForge

-- 3.2.4.9/S3: Validation values (e.g. certified "Yes/No" statements) should only be applied to networks where sufficient context specific data is available in order to approve this value.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  networkId : Nat
  contextDataAvailable : Bool
  validationValue : Option Bool
  deriving DecidableEq, Repr

structure Output where
  validationValue : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.contextDataAvailable
  post := fun i o => o.validationValue = i.validationValue.getD false

example : Spec.pre { networkId := 1, contextDataAvailable := true,
                     validationValue := some true } ∧
          Spec.post { networkId := 1, contextDataAvailable := true,
                      validationValue := some true }
                    { validationValue := true } := by
  unfold Spec; decide
