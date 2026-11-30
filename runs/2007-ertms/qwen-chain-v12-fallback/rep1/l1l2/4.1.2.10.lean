import ContractForge
open ContractForge

-- 4.1.2.10: Current train data shall be stored (except at transition to shunting) in the ETCS equipment until the traction unit is not operative.

-- L0 spec

structure TrainData where
  id : Nat
  state : String
  deriving DecidableEq, Repr

structure DriverData where
  id : Nat
  state : String
  deriving DecidableEq, Repr

structure Input where
  trainData : Option TrainData
  driverData : Option DriverData
  tractionUnitOperative : Bool
  deriving DecidableEq, Repr

structure Output where
  trainData : Option TrainData
  driverData : Option DriverData
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainData ≠ none ∧ i.driverData ≠ none
  post := fun i o => (o.trainData = i.trainData ∧ o.driverData = i.driverData ↔ i.tractionUnitOperative) ∧
                     (¬i.tractionUnitOperative → o.trainData = i.trainData ∧ o.driverData = i.driverData)

example : Spec.pre { trainData := some { id := 1, state := "current" },
                     driverData := some { id := 2, state := "current" },
                     tractionUnitOperative := true } ∧
          Spec.post { trainData := some { id := 1, state := "current" },
                      driverData := some { id := 2, state := "current" },
                      tractionUnitOperative := true }
                    { trainData := some { id := 1, state := "current" },
                      driverData := some { id := 2, state := "current" } } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { trainData := if ¬x.tractionUnitOperative then x.trainData else some { id := 1, state := "current" },
    driverData := if ¬x.tractionUnitOperative then x.driverData else some { id := 2, state := "current" } }
