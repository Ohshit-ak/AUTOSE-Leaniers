import ContractForge
open ContractForge

-- 11.5.4/S1: The user-to-user information element in the SETUP, ALERT or CONNECT messages, as defined in [EN 301 515, Index [16]], shall be used to transfer the functional number of the calling party to the called party.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  functionalNumber : String
  deriving DecidableEq, Repr

structure Output where
  transferredNumber : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber ≠ ""
  post := fun i o => o.transferredNumber = i.functionalNumber

example : Spec.pre { functionalNumber := "1234567890" } ∧
          Spec.post { functionalNumber := "1234567890" }
                    { transferredNumber := "1234567890" } := by
  unfold Spec; decide
