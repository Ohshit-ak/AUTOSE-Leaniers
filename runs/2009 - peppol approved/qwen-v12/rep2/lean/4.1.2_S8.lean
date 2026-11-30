import ContractForge
open ContractForge

-- 4.1.2/S8: Even if a country hasn't defined a pilot implementation for a VCD it can receive and interpret a VCD according to the information provided by the pre-VCD mapping tool.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  vcdInfo : String
  hasPilotImplementation : Bool
  deriving DecidableEq, Repr

structure Output where
  interpretedVCD : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => (o.interpretedVCD = "VCD according to the information provided by the pre-VCD mapping tool" ↔ i.hasPilotImplementation) ∧
                     (i.hasPilotImplementation = false → o.interpretedVCD = "VCD from another country")

example : Spec.pre { vcdInfo := "example info", hasPilotImplementation := true } ∧
          Spec.post { vcdInfo := "example info", hasPilotImplementation := true }
                    { interpretedVCD := "VCD according to the information provided by the pre-VCD mapping tool" } := by
  unfold Spec; decide

example : Spec.pre { vcdInfo := "VCD from another country", hasPilotImplementation := false } ∧
          Spec.post { vcdInfo := "VCD from another country", hasPilotImplementation := false }
                    { interpretedVCD := "VCD from another country" } := by
  unfold Spec; decide
