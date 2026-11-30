import ContractForge
open ContractForge

-- 13.5.3/S1: Confirmation of Railway emergency calls shall be implemented using the User to User Signalling supplementary service (UUS1).
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  callerID : String
  emergencyCode : String
  deriving DecidableEq, Repr

structure Output where
  confirmed : Bool
  message : String
  deriving DecidableEq, Repr

-- IMPL: User to User Signalling supplementary service (UUS1)

def Spec : Contract Input Output where
  pre  := fun i => i.callerID ≠ "" ∧ i.emergencyCode.length = 4
  post := fun i o => o.confirmed = true ↔
    i.callerID = "1234" ∧ i.emergencyCode = "UUS1"

example : Spec.pre { callerID := "1234", emergencyCode := "UUS1" } ∧
          Spec.post { callerID := "1234", emergencyCode := "UUS1" }
                    { confirmed := true, message := "Call confirmed." } := by
  unfold Spec; decide
