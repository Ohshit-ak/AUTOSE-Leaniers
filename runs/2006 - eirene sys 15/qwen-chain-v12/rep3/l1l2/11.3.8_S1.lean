import ContractForge
open ContractForge

-- 11.3.8/S1: The network operator shall implement the required functionality to validate the information exchanged between the mobile and network on registration and deregistration.

-- L0 spec

structure Input where
  msisdn   : String
  imsi     : String
  location : String
  deriving DecidableEq, Repr

structure Output where
  valid   : Bool
  msisdn  : String
  imsi    : String
  location: String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.msisdn ≠ "" ∧ i.imsi ≠ "" ∧ i.location ≠ ""
  post := fun i o => (o.valid = true ↔
    i.location = "valid_location" ∧
    (i.msisdn = o.msisdn ∨ i.msisdn = "wildcard") ∧
    (i.imsi = o.imsi ∨ i.imsi = "wildcard"))

example : Spec.pre { msisdn := "1234567890", imsi := "1234567890", location := "valid_location" } ∧
          Spec.post { msisdn := "1234567890", imsi := "1234567890", location := "valid_location" }
                    { valid := true, msisdn := "1234567890", imsi := "1234567890", location := "valid_location" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { valid := decide (x.location = "valid_location" ∧ (x.msisdn = x.msisdn ∨ x.msisdn = "wildcard") ∧ (x.imsi = x.imsi ∨ x.imsi = "wildcard")),
    msisdn := x.msisdn,
    imsi := x.imsi,
    location := x.location }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
