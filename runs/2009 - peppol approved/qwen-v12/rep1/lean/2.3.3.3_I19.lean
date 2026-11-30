import ContractForge
open ContractForge

-- 2.3.3.3/I19: A VCD will carry a unique identifier and information about security and quality enhancing policies used by the certified VCD Service Provider when compiling the file.
-- compiles: True · rejects_bad_example: True · checked: True

structure UniqueIdentifier where
  id : Nat
  deriving DecidableEq, Repr

structure SecurityPolicy where
  policy : String
  deriving DecidableEq, Repr

structure QualityPolicy where
  policy : String
  deriving DecidableEq, Repr

structure Input where
  uniqueIdentifier : UniqueIdentifier
  securityPolicies : List SecurityPolicy
  qualityPolicies  : List QualityPolicy
  deriving DecidableEq, Repr

structure Output where
  uniqueIdentifier : UniqueIdentifier
  securityPolicies : List SecurityPolicy
  qualityPolicies  : List QualityPolicy
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.uniqueIdentifier.id ≠ 0
  post := fun i o => o.uniqueIdentifier = i.uniqueIdentifier ∧
                     o.securityPolicies = i.securityPolicies ∧
                     o.qualityPolicies = i.qualityPolicies

example : Spec.pre { uniqueIdentifier := { id := 1 },
                     securityPolicies := [],
                     qualityPolicies := [] } ∧
          Spec.post { uniqueIdentifier := { id := 1 },
                      securityPolicies := [],
                      qualityPolicies := [] }
                    { uniqueIdentifier := { id := 1 },
                      securityPolicies := [],
                      qualityPolicies := [] } := by
  unfold Spec; decide
