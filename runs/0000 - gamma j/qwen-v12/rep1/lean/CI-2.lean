import ContractForge
open ContractForge

-- CI-2: The WebOrder system shall send an e-mail to System Administrator regarding any technical queries from customers or sales people.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  queryFrom : String
  sender    : String
  deriving DecidableEq, Repr

structure Output where
  sentTo    : String
  subject   : String
  body      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.queryFrom ≠ "" ∧ i.sender = "customer" ∨ i.sender = "sales"
  post := fun i o => o.sentTo = "system.administrator@example.com" ∧
                     o.subject = "Technical Query from " ++ i.sender ++ ": " ++ i.queryFrom ∧
                     o.body = "Customer or sales person " ++ i.sender ++ " has sent a technical query: " ++ i.queryFrom

example : Spec.pre { queryFrom := "How to reset password?", sender := "customer" } ∧
          Spec.post { queryFrom := "How to reset password?", sender := "customer" }
                     { sentTo := "system.administrator@example.com", subject := "Technical Query from customer: How to reset password?", body := "Customer or sales person customer has sent a technical query: How to reset password?" } := by
  unfold Spec; decide
