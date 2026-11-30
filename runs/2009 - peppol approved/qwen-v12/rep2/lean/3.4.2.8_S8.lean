import ContractForge
open ContractForge

-- 3.4.2.8/S8: Requirement The PEPPOL infrastructure SHOULD have the capability to submit a bid which contains a VCD.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  bid : String
  vcd : String
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.bid ≠ "" ∧ i.vcd ≠ ""
  post := fun i o => (o.success = true ↔ i.bid ≠ "" ∧ i.vcd ≠ "") ∧
                     (o.success = false → o.message = "VCD submission failed")

example : Spec.pre { bid := "12345", vcd := "VCD123" } ∧
          Spec.post { bid := "12345", vcd := "VCD123" }
                    { success := true, message := "" } := by
  unfold Spec; decide
