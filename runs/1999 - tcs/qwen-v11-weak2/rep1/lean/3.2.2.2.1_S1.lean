import ContractForge
open ContractForge

-- 3.2.2.2.1/S1: The TCS shall permit the operator to control the payload using all methods supported by the payload installed in the selected AV. [SSS152] The TCS shall provide a graphical user interface display for the purpose of controlling the payload. [SSS153] The TCS shall provide override of payload automated as well as preprogrammed inputs. [SSS154]
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  payloadControlMode : String
  overrideEnabled    : Bool
  deriving DecidableEq, Repr

structure Output where
  payloadControlMode : String
  overrideEnabled    : Bool
  payloadStatus      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.overrideEnabled
  post := fun i o => 
    o.payloadControlMode = i.payloadControlMode ∧
    o.overrideEnabled = i.overrideEnabled ∧
    (o.payloadControlMode = "manual" ↔ o.payloadStatus = "controlled manually") ∧
    (o.payloadControlMode = "override" → o.payloadStatus = "controlled manually") ∧
    (o.payloadControlMode = "automated" → o.payloadStatus = "controlled automatically")

example : Spec.pre { payloadControlMode := "manual", overrideEnabled := true } ∧ Spec.post { payloadControlMode := "manual", overrideEnabled := true } { payloadControlMode := "manual", overrideEnabled := true, payloadStatus := "controlled manually" } := by
  unfold Spec; decide
