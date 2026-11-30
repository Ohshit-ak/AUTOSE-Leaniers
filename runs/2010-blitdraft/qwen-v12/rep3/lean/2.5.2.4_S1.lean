import ContractForge
open ContractForge

-- 2.5.2.4/S1: The system shall send a notification email to a Client Services email distribution list if the user is directed to the xxx error page.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  clientServicesEmails : List String
  deriving DecidableEq, Repr

structure Output where
  sentEmail : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.clientServicesEmails.length > 0
  post := fun i o => o.sentEmail = true ↔
    i.clientServicesEmails.length > 0

example : Spec.pre { clientServicesEmails := ["cs1@example.com", "cs2@example.com"] } ∧
          Spec.post { clientServicesEmails := ["cs1@example.com", "cs2@example.com"] }
                    { sentEmail := true } := by
  unfold Spec; decide
