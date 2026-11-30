import ContractForge
open ContractForge

-- 11.5.4/S1: The user-to-user information element in the SETUP, ALERT or CONNECT messages, as defined in [EN 301 515, Index [16]], shall be used to transfer the functional number of the calling party to the called party.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  messageType : String -- "SETUP", "ALERT", or "CONNECT"
  functionalNumber : String
  deriving DecidableEq, Repr

structure Output where
  functionalNumber : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.messageType ∈ ["SETUP", "ALERT", "CONNECT"]
  post := fun i o => o.functionalNumber = i.functionalNumber

example : Spec.pre { messageType := "SETUP", functionalNumber := "12345" } ∧
          Spec.post { messageType := "SETUP", functionalNumber := "12345" }
                    { functionalNumber := "12345" } := by
  unfold Spec; decide
