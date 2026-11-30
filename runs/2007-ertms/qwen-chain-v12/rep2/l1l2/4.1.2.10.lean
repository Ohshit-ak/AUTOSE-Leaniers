import ContractForge
open ContractForge

-- 4.1.2.10: Current train data shall be stored (except at transition to shunting) in the ETCS equipment until the traction unit is not operative.

-- L0 spec

structure TrainData where
  id : Nat
  status : String
  deriving DecidableEq, Repr

structure Input where
  trainData : Option TrainData
  tractionUnitOperative : Bool
  deriving DecidableEq, Repr

structure Output where
  trainData : Option TrainData
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainData ≠ none
  post := fun i o => (o.trainData = i.trainData ↔ i.tractionUnitOperative) ∧
                     (o.trainData = none → i.trainData = none)

example : Spec.pre { trainData := some { id := 1, status := "operational" },
                     tractionUnitOperative := true } ∧
          Spec.post { trainData := some { id := 1, status := "operational" },
                      tractionUnitOperative := true }
                    { trainData := some { id := 1, status := "operational" } } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { trainData := x.trainData }
