import ContractForge
open ContractForge

-- 3.3.2/S7: Microprocessor software in particular tends to contain hardware specific software, though one should try to keep it as hardware independent as possible, isolating different software layers.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  initCode : String
  opCode   : String
  deriving DecidableEq, Repr

structure Output where
  result   : String
  hardware : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.initCode ≠ "" ∧ i.opCode ≠ ""
  post := fun i o => (o.hardware = "hardware-specific-code" ↔ i.initCode = "hardware-specific-code") ∧
                     o.result = i.opCode

example : Spec.pre { initCode := "hardware-specific-code", opCode := "operation-code" } ∧
          Spec.post { initCode := "hardware-specific-code", opCode := "operation-code" }
                    { result := "operation-code", hardware := "hardware-specific-code" } := by
  unfold Spec; decide
