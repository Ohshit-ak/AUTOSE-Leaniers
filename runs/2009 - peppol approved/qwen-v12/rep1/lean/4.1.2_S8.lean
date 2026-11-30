import ContractForge
open ContractForge

-- 4.1.2/S8: Even if a country hasn't defined a pilot implementation for a VCD it can receive and interpret a VCD according to the information provided by the pre-VCD mapping tool.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  vcdInfo : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    (i.vcdInfo ≠ "" ∧
     (i.vcdInfo.contains "pilot implementation" →
      i.vcdInfo.contains "VCD" ∧
      i.vcdInfo.contains "pilot" ∧
      i.vcdInfo.contains "interpret" ∧
      i.vcdInfo.contains "pre-VCD mapping tool"))

example : Spec.pre { vcdInfo := "" } ∧ Spec.post { vcdInfo := "" } { valid := false } := by
  unfold Spec; decide
