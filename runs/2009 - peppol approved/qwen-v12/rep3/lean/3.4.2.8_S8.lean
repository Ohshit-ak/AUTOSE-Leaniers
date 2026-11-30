import ContractForge
open ContractForge

-- 3.4.2.8/S8: Requirement The PEPPOL infrastructure SHOULD have the capability to submit a bid which contains a VCD.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  bid     : String
  vcd     : String
  success : Bool
  deriving DecidableEq, Repr

structure Output where
  submitted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.bid ≠ "" ∧ i.vcd ≠ "" ∧ i.success
  post := fun i o => o.submitted ↔
    (i.success = true ∧
     (i.bid.length ≤ 100 ∧ i.vcd.length ≤ 100 ∧
      i.bid.toList.all Char.isAlphanum = true ∧ i.vcd.toList.all Char.isAlphanum = true))

example : Spec.pre { bid := "BID1234567890", vcd := "VCD1234567890", success := true } ∧ Spec.post { bid := "BID1234567890", vcd := "VCD1234567890", success := true } { submitted := true } := by
  unfold Spec; decide
