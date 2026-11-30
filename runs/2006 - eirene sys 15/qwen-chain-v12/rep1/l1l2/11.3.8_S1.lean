import ContractForge
open ContractForge

-- 11.3.8/S1: The network operator shall implement the required functionality to validate the information exchanged between the mobile and network on registration and deregistration.

-- L0 spec

structure Input where
  mobileNumber : String
  location    : String
  deriving DecidableEq, Repr

structure Output where
  valid     : Bool
  location  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mobileNumber ≠ "" ∧ i.location ≠ ""
  post := fun i o => (o.valid = true ↔ i.location = "registered") ∧
                     (o.valid = false ↔ i.location = "deregistered") ∧
                     o.location = i.location

example : Spec.pre { mobileNumber := "1234567890", location := "registered" } ∧
          Spec.post { mobileNumber := "1234567890", location := "registered" }
                    { valid := true, location := "registered" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { valid := decide (x.location = "registered"),
    location := x.location }
