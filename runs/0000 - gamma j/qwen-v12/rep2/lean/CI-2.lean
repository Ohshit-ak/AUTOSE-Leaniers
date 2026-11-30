import ContractForge
open ContractForge

-- CI-2: The WebOrder system shall send an e-mail to System Administrator regarding any technical queries from customers or sales people.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  queryFrom : String
  sender    : String
  deriving DecidableEq, Repr

structure Output where
  sentTo     : String
  subject    : String
  body       : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.queryFrom ≠ "" ∧ i.sender = "customer" ∨ i.sender = "sales"
  post := fun i o => o.sentTo = "system.administrator" ∧
                     o.subject = "Technical Query from " ++ i.sender ++ " - " ++ i.queryFrom ∧
                     o.body = "Customer/Sales Person: " ++ i.sender ++ "\nQuery: " ++ i.queryFrom

example : Spec.pre { queryFrom := "How to use the system?", sender := "customer" } ∧
          Spec.post { queryFrom := "How to use the system?", sender := "customer" }
                     { sentTo := "system.administrator", subject := "Technical Query from customer - How to use the system?", body := "Customer/Sales Person: customer\nQuery: How to use the system?" } := by
  unfold Spec; decide
