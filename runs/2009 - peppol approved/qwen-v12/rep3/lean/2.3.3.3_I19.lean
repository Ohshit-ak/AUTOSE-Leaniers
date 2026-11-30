import ContractForge
open ContractForge

-- 2.3.3.3/I19: A VCD will carry a unique identifier and information about security and quality enhancing policies used by the certified VCD Service Provider when compiling the file.
-- compiles: True · rejects_bad_example: True · checked: True

structure UniqueIdentifier where
  id : Nat
  deriving DecidableEq, Repr

structure SecurityPolicies where
  policy1 : Bool
  policy2 : Bool
  policy3 : Bool
  deriving DecidableEq, Repr

structure QualityEnhancingPolicies where
  policyA : Bool
  policyB : Bool
  policyC : Bool
  deriving DecidableEq, Repr

structure Input where
  uniqueId : UniqueIdentifier
  securityPolicies : SecurityPolicies
  qualityPolicies : QualityEnhancingPolicies
  deriving DecidableEq, Repr

structure Output where
  uniqueId : UniqueIdentifier
  securityPolicies : SecurityPolicies
  qualityPolicies : QualityEnhancingPolicies
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.uniqueId.id ≠ 0
  post := fun i o => (o.uniqueId = i.uniqueId) ∧
                     (o.securityPolicies = i.securityPolicies) ∧
                     (o.qualityPolicies = i.qualityPolicies)

example : Spec.pre { uniqueId := { id := 12345 },
                     securityPolicies := { policy1 := true, policy2 := false, policy3 := true },
                     qualityPolicies := { policyA := true, policyB := false, policyC := true } } ∧
          Spec.post { uniqueId := { id := 12345 },
                      securityPolicies := { policy1 := true, policy2 := false, policy3 := true },
                      qualityPolicies := { policyA := true, policyB := false, policyC := true } }
                    { uniqueId := { id := 12345 },
                      securityPolicies := { policy1 := true, policy2 := false, policy3 := true },
                      qualityPolicies := { policyA := true, policyB := false, policyC := true } } := by
  unfold Spec; decide
