import ContractForge
open ContractForge

-- 5.2.3.31: 5.2.3.31 The driver of the previously registered train shall be informed (by audible and visual indications) that his train number has been overridden by another driver. (M)

-- L0 spec

structure Train where
  number : Nat
  driver : String
  deriving DecidableEq, Repr

structure Input where
  previousTrain : Train
  newTrain      : Train
  overriding    : Bool
  driverNotified : Bool
  deriving DecidableEq, Repr

structure Output where
  previousTrain : Train
  newTrain      : Train
  driverNotified : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.previousTrain.driver ≠ "" ∧ i.newTrain.driver ≠ "" ∧ i.overriding = true
  post := fun i o => (o.driverNotified = true ↔
    i.previousTrain.driver = i.newTrain.driver) ∧
    (o.driverNotified = false ↔
    i.previousTrain.driver ≠ i.newTrain.driver)

example : Spec.pre { previousTrain := { number := 1, driver := "Alice" },
                     newTrain := { number := 2, driver := "Alice" },
                     overriding := true,
                     driverNotified := true } ∧
          Spec.post { previousTrain := { number := 1, driver := "Alice" },
                      newTrain := { number := 2, driver := "Alice" },
                      overriding := true,
                      driverNotified := true }
                    { previousTrain := { number := 1, driver := "Alice" },
                      newTrain := { number := 2, driver := "Alice" },
                      driverNotified := true } := by
  unfold Spec; decide

example : Spec.pre { previousTrain := { number := 1, driver := "Alice" },
                     newTrain := { number := 2, driver := "Bob" },
                     overriding := true,
                     driverNotified := false } ∧
          Spec.post { previousTrain := { number := 1, driver := "Alice" },
                      newTrain := { number := 2, driver := "Bob" },
                      overriding := true,
                      driverNotified := false }
                    { previousTrain := { number := 1, driver := "Alice" },
                      newTrain := { number := 2, driver := "Bob" },
                      driverNotified := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { previousTrain := x.previousTrain,
    newTrain := x.newTrain,
    driverNotified := decide (x.previousTrain.driver = x.newTrain.driver) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
