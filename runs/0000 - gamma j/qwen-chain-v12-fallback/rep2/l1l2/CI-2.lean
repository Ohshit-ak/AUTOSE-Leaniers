import ContractForge
open ContractForge

-- CI-2: The WebOrder system shall send an e-mail to System Administrator regarding any technical queries from customers or sales people.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sentTo := "system.administrator",
    subject := "Technical Query from " ++ x.sender ++ " - " ++ x.queryFrom,
    body := "Customer/Sales Person: " ++ x.sender ++ "\nQuery: " ++ x.queryFrom }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
