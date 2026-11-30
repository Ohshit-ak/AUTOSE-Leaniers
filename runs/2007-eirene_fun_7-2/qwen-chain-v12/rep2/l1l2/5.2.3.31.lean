import ContractForge
open ContractForge

-- 5.2.3.31: 5.2.3.31 The driver of the previously registered train shall be informed (by audible and visual indications) that his train number has been overridden by another driver. (M)

-- L0 spec

structure Train where
  trainNumber : Nat
  driver      : String
  deriving DecidableEq, Repr

structure Input where
  previousTrain : Train
  newTrain      : Train
  deriving DecidableEq, Repr

structure Output where
  previousTrain : Train
  newTrain      : Train
  driverNotified : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.previousTrain.trainNumber < 10000 ∧ i.newTrain.trainNumber < 10000
  post := fun i o => o.driverNotified = true ∧
                     (o.previousTrain.driver = i.previousTrain.driver ∧
                      o.previousTrain.trainNumber = i.previousTrain.trainNumber) ∧
                     (o.newTrain.driver = i.newTrain.driver ∧
                      o.newTrain.trainNumber = i.newTrain.trainNumber)

example : Spec.pre { previousTrain := { trainNumber := 1234, driver := "John" },
                     newTrain := { trainNumber := 5678, driver := "Jane" } } ∧
          Spec.post { previousTrain := { trainNumber := 1234, driver := "John" },
                      newTrain := { trainNumber := 5678, driver := "Jane" } }
                    { previousTrain := { trainNumber := 1234, driver := "John" },
                      newTrain := { trainNumber := 5678, driver := "Jane" },
                      driverNotified := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { previousTrain := x.previousTrain,
    newTrain := x.newTrain,
    driverNotified := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
