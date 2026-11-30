import ContractForge
open ContractForge

-- 4.9.10.5: The driver shall be able to use the Reversing function without needing to re-confirm the train data.

-- L0 spec

structure TrainData where
  trainNumber : String
  direction   : String
  deriving DecidableEq, Repr

structure Input where
  trainData : TrainData
  deriving DecidableEq, Repr

structure Output where
  trainData : TrainData
  success   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainData.trainNumber ≠ "" ∧ i.trainData.direction ≠ ""
  post := fun i o => o.success = true ∧
                     (o.trainData.trainNumber = i.trainData.trainNumber ∧
                      o.trainData.direction = "reverse" ↔ i.trainData.direction = "up") ∧
                     (o.trainData.trainNumber = i.trainData.trainNumber ∧
                      o.trainData.direction = "up" ↔ i.trainData.direction = "reverse")

example : Spec.pre { trainData := { trainNumber := "1234", direction := "up" } } ∧
          Spec.post { trainData := { trainNumber := "1234", direction := "up" } }
                     { trainData := { trainNumber := "1234", direction := "reverse" }, success := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { trainData := { trainNumber := x.trainData.trainNumber, direction := if x.trainData.direction = "up" then "reverse" else "up" },
    success := true }
