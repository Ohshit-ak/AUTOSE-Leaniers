import ContractForge
open ContractForge

-- 1.2.2/S4: Although developed as a total package, the TCS will be scaleable to meet the user's requirements for deployment.

-- L0 spec

structure Input where
  deploymentSize : Nat
  numControllers : Nat
  numSensors     : Nat
  deriving DecidableEq, Repr

structure Output where
  deploymentSize : Nat
  numControllers : Nat
  numSensors     : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.deploymentSize > 0
  post := fun i o => o.deploymentSize = i.deploymentSize ∧
                     (if i.deploymentSize ≥ 100 then
                       o.numControllers = i.numControllers ∧
                       o.numSensors = i.numSensors
                     else
                       o.numControllers ≥ i.deploymentSize / 10 ∧
                       o.numControllers ≤ i.numControllers ∧
                       o.numSensors ≥ i.deploymentSize / 5 ∧
                       o.numSensors ≤ i.numSensors)

example : Spec.pre { deploymentSize := 50, numControllers := 6, numSensors := 10 } ∧ Spec.post { deploymentSize := 50, numControllers := 6, numSensors := 10 } { deploymentSize := 50, numControllers := 6, numSensors := 10 } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { deploymentSize := x.deploymentSize,
    numControllers := if x.deploymentSize ≥ 100 then x.numControllers else x.deploymentSize / 10,
    numSensors := if x.deploymentSize ≥ 100 then x.numSensors else x.deploymentSize / 5 }
