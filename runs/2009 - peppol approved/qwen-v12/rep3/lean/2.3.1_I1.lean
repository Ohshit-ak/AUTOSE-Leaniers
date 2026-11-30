import ContractForge
open ContractForge

-- 2.3.1/I1: Structural VCD package data: Data that describes the VCD-Package as a whole, e.g. VCD Unique Identifier, VCD issuing time, VCD service provider etc.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  uniqueId       : String
  issuingTime    : Nat
  serviceProvider : String
  deriving DecidableEq, Repr

structure Output where
  uniqueId       : String
  issuingTime    : Nat
  serviceProvider : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.uniqueId ≠ "" ∧ 0 < i.issuingTime ∧ i.serviceProvider ≠ ""
  post := fun i o => o.uniqueId = i.uniqueId ∧
                     o.issuingTime = i.issuingTime ∧
                     o.serviceProvider = i.serviceProvider

example : Spec.pre { uniqueId := "VCD123", issuingTime := 1623456789, serviceProvider := "VCD Service" } ∧
          Spec.post { uniqueId := "VCD123", issuingTime := 1623456789, serviceProvider := "VCD Service" }
                    { uniqueId := "VCD123", issuingTime := 1623456789, serviceProvider := "VCD Service" } := by
  unfold Spec; decide
