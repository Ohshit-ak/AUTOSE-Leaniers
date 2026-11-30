import ContractForge
open ContractForge

-- 5.2.2.17: 5.2.2.17 If the system is not able to connect the call, an audible and visual indication shall be provided to the driver. (M) Send Railway emergency call
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  radioId : Nat
  attempting : Bool
  deriving DecidableEq, Repr

structure Output where
  connected : Bool
  audibleIndication : Bool
  visualIndication : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.attempting
  post := fun i o => (o.connected = false ↔
    (o.audibleIndication = true ∧ o.visualIndication = true))

example : Spec.pre { radioId := 5, attempting := true } ∧
          Spec.post { radioId := 5, attempting := true }
                    { connected := false, audibleIndication := true, visualIndication := true } := by
  unfold Spec; decide
