import ContractForge
open ContractForge

-- 4.1.2/S8: Even if a country hasn't defined a pilot implementation for a VCD it can receive and interpret a VCD according to the information provided by the pre-VCD mapping tool.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  countryDefinedPilot : Bool
  vcdInfo             : String
  deriving DecidableEq, Repr

structure Output where
  canReceiveVCD : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.canReceiveVCD ↔
    (i.countryDefinedPilot = true → i.vcdInfo ≠ "") ∧
    (i.countryDefinedPilot = false → i.vcdInfo = "" → o.canReceiveVCD = false)

example : Spec.pre { countryDefinedPilot := false, vcdInfo := "someVCDInfo" } ∧ Spec.post { countryDefinedPilot := false, vcdInfo := "someVCDInfo" } { canReceiveVCD := true } := by
  unfold Spec; decide
