import ContractForge
open ContractForge

-- 11.5.4/S1: The user-to-user information element in the SETUP, ALERT or CONNECT messages, as defined in [EN 301 515, Index [16]], shall be used to transfer the functional number of the calling party to the called party.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  message_type : String  -- "SETUP", "ALERT", or "CONNECT"
  functional_number : String
  deriving DecidableEq, Repr

structure Output where
  message_type : String  -- "SETUP", "ALERT", or "CONNECT"
  functional_number : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message_type ∈ ["SETUP", "ALERT", "CONNECT"]
  post := fun i o => o.message_type = i.message_type ∧
                     o.functional_number = i.functional_number

example : Spec.pre { message_type := "SETUP", functional_number := "12345" } ∧
          Spec.post { message_type := "SETUP", functional_number := "12345" }
                    { message_type := "SETUP", functional_number := "12345" } := by
  unfold Spec; decide
