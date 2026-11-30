import ContractForge
open ContractForge

-- 1.2.2/S4: Although developed as a total package, the TCS will be scaleable to meet the user's requirements for deployment.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  deploymentSize : Nat
  systemComponents : List String
  deriving DecidableEq, Repr

structure Output where
  deploymentSize : Nat
  systemComponents : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.deploymentSize ≥ 1
  post := fun i o => o.deploymentSize = i.deploymentSize ∧
                     o.systemComponents.length = i.deploymentSize ∧
                     (∀ c ∈ o.systemComponents, c ≠ "" ∧ c ∈ ["sensor", "actuator", "processor"])

example : Spec.pre { deploymentSize := 3, systemComponents := ["sensor", "actuator", "processor"] } ∧
          Spec.post { deploymentSize := 3, systemComponents := ["sensor", "actuator", "processor"] }
                    { deploymentSize := 3, systemComponents := ["sensor", "actuator", "processor"] } := by
  unfold Spec; decide
