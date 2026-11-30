import ContractForge
open ContractForge

-- 11.2.1.2: 11.2.1.2 The primary usage of functional addressing will be for controllers to establish communications with train drivers by making use of the train number. The train number will vary between journeys although EIRENE equipment in the cab is unlikely to change. (I)

-- L0 spec

structure Input where
  trainNumber : String
  driverAddress : String
  deriving DecidableEq, Repr

structure Output where
  established : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumber ≠ "" ∧ i.driverAddress ≠ ""
  post := fun i o => o.established = true ↔
    (i.trainNumber = "1234" ∨ i.trainNumber = "5678") ∧
    (o.message = "Communication established." ↔ o.established = true) ∧
    (o.message = "Invalid train number or driver address." ↔ o.established = false)

example : Spec.pre { trainNumber := "1234", driverAddress := "A123" } ∧
          Spec.post { trainNumber := "1234", driverAddress := "A123" }
                    { established := true, message := "Communication established." } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { established := decide (x.trainNumber = "1234" ∨ x.trainNumber = "5678"),
    message := if x.trainNumber = "1234" ∨ x.trainNumber = "5678" then
      "Communication established."
    else
      "Invalid train number or driver address." }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
