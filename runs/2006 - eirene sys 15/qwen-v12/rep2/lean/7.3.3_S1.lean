import ContractForge
open ContractForge

-- 7.3.3/S1: It shall be possible to register and deregister a functional number by the user entering his functional number, which is transmitted to the ground along with the subscriber's IMSI, using USSD (see section 11).
-- compiles: True · rejects_bad_example: True · checked: True

structure FunctionalNumber where
  number : String
  deriving DecidableEq, Repr

structure Input where
  functionalNumber : String
  subscriberIMSI  : String
  deregister     : Bool
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber ≠ "" ∧ i.subscriberIMSI ≠ ""
  post := fun i o => 
    o.registered ↔ 
    (i.deregister → 
      false) ∧
    (¬i.deregister → 
      i.functionalNumber.toList.all Char.isDigit = true ∧
      i.functionalNumber.length = 10)

example : Spec.pre { functionalNumber := "1234567890", subscriberIMSI := "IMSI123456789012345", deregister := false } ∧
          Spec.post { functionalNumber := "1234567890", subscriberIMSI := "IMSI123456789012345", deregister := false }
                    { registered := true } := by
  unfold Spec; decide
