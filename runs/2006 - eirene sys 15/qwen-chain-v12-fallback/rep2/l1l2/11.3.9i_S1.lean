import ContractForge
open ContractForge

-- 11.3.9i/S1: In the event of a registration procedure failing owing to the functional number already being registered to another mobile, the Cab radio shall be capable of providing the user with the ability to perform automatically the forced de-registration of the previously registered mobile and the registration of this functional number to the user's mobile.

-- L0 spec

structure Input where
  functionalNumber : String
  registeredMobiles : List String
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  newRegistration : Bool
  deRegistration : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber ≠ ""
  post := fun i o => (o.success = true ↔
    (o.newRegistration = true ∧ o.deRegistration = true) ∧
    (∃ m ∈ i.registeredMobiles, m = i.functionalNumber) ∧
    ∃ m ∈ i.registeredMobiles, m ≠ i.functionalNumber)

example : Spec.pre { functionalNumber := "1234567890", registeredMobiles := ["1234567890", "9876543210"] } ∧
          Spec.post { functionalNumber := "1234567890", registeredMobiles := ["1234567890", "9876543210"] }
                    { success := true, newRegistration := true, deRegistration := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { success := x.registeredMobiles.any (· = x.functionalNumber) ∧
               x.registeredMobiles.any (· ≠ x.functionalNumber),
    newRegistration := x.registeredMobiles.any (· = x.functionalNumber),
    deRegistration := x.registeredMobiles.any (· ≠ x.functionalNumber) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
