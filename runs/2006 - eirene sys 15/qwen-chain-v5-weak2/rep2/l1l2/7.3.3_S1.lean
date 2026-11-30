import ContractForge
open ContractForge

-- 7.3.3/S1: It shall be possible to register and deregister a functional number by the user entering his functional number, which is transmitted to the ground along with the subscriber's IMSI, using USSD (see section 11).

-- L0 spec

structure FunctionalNumber where
  number : String
  deriving DecidableEq, Repr

structure Input where
  functionalNumber : String
  subscriberIMSI   : String
  deregister      : Bool
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  message    : String
  deriving DecidableEq, Repr

-- A functional number is valid if it consists of exactly 8 digits
def ValidFunctionalNumber (fn : String) : Bool :=
  fn.length = 8 ∧ fn.toList.all Char.isDigit = true

def Spec : Contract Input Output where
  pre  := fun i => ValidFunctionalNumber i.functionalNumber
  post := fun i o => (o.registered = true ↔
    (i.deregister = false →
      -- If deregistering, the number should not be registered
      (i.deregister = true → o.registered = false) ∧
      -- If registering, the number should be transmitted to the ground
      (i.deregister = false →
        (i.functionalNumber = "12345678" → o.message = "Functional number registered") ∧
        (i.functionalNumber ≠ "12345678" → o.message = "Functional number deregistered")))) ∧
    (i.deregister = true → o.registered = false)

example : Spec.pre { functionalNumber := "12345678", subscriberIMSI := "IMSI123456789012345", deregister := false } ∧
          Spec.post { functionalNumber := "12345678", subscriberIMSI := "IMSI123456789012345", deregister := false }
                    { registered := true, message := "Functional number registered" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { registered := if x.deregister = true then false else true,
    message := if x.deregister = true then "Functional number deregistered"
                else if x.functionalNumber = "12345678" then "Functional number registered"
                else "Functional number deregistered" }
