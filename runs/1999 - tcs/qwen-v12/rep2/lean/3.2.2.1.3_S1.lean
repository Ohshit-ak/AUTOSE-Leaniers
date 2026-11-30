import ContractForge
open ContractForge

-- 3.2.2.1.3/S1: The TCS shall provide the functionality to control, monitor, and display the operation of the Air Data Terminal (ADT). [SSS132] This control will include control of the ADT antenna and of the ADT transmitter and receiver.
-- compiles: True · rejects_bad_example: None · checked: False

structure ADTControl where
  antennaControl : Bool
  transmitterControl : Bool
  receiverControl : Bool
  deriving DecidableEq, Repr

structure Input where
  antennaControl : Bool
  transmitterControl : Bool
  receiverControl : Bool
  deriving DecidableEq, Repr

structure Output where
  antennaControl : Bool
  transmitterControl : Bool
  receiverControl : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.antennaControl ∨ i.transmitterControl ∨ i.receiverControl
  post := fun i o => o.antennaControl = i.antennaControl ∧
                     o.transmitterControl = i.transmitterControl ∧
                     o.receiverControl = i.receiverControl

example : Spec.pre { antennaControl := true, transmitterControl := false, receiverControl := false } ∧
          Spec.post { antennaControl := true, transmitterControl := false, receiverControl := false }
                    { antennaControl := true, transmitterControl := false, receiverControl := false } := by
  unfold Spec; decide
