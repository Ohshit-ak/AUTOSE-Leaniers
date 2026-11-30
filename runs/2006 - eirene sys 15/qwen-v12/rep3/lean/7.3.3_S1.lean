import ContractForge
open ContractForge

-- 7.3.3/S1: It shall be possible to register and deregister a functional number by the user entering his functional number, which is transmitted to the ground along with the subscriber's IMSI, using USSD (see section 11).
-- compiles: True · rejects_bad_example: None · checked: False

structure FunctionalNumber where
  number : String
  deriving DecidableEq, Repr

structure Input where
  number : String
  subscriberImsi : String
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.number ≠ "" ∧ i.subscriberImsi ≠ ""
  post := fun i o => (o.registered = true ↔
    i.number = i.number ∧ i.subscriberImsi = i.subscriberImsi) ∧
    (o.registered = false → o.message = "Functional number or IMSI invalid")

example : Spec.pre { number := "1234567890", subscriberImsi := "IMSI123456789012345" } ∧ Spec.post { number := "1234567890", subscriberImsi := "IMSI123456789012345" } { registered := true, message := "Functional number registered" } := by
  unfold Spec; decide
