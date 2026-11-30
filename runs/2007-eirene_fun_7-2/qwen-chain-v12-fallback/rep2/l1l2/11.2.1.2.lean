import ContractForge
open ContractForge

-- 11.2.1.2: 11.2.1.2 The primary usage of functional addressing will be for controllers to establish communications with train drivers by making use of the train number. The train number will vary between journeys although EIRENE equipment in the cab is unlikely to change. (I)

-- L0 spec

structure TrainNumber where
  value : Nat
  deriving DecidableEq, Repr

structure Input where
  trainNumber : TrainNumber
  cabEquipment : Nat
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumber.value ≠ 0
  post := fun i o => (o.success = true ↔
    i.trainNumber.value = i.cabEquipment) ∧
    (o.success = false → o.message = "Train number does not match cab equipment")

example : Spec.pre { trainNumber := { value := 123 }, cabEquipment := 123 } ∧
          Spec.post { trainNumber := { value := 123 }, cabEquipment := 123 }
                    { success := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { success := decide (x.trainNumber.value = x.cabEquipment),
    message := if x.trainNumber.value = x.cabEquipment then "" else "Train number does not match cab equipment" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
