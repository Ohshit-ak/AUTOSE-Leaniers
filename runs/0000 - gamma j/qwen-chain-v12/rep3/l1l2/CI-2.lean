import ContractForge
open ContractForge

-- CI-2: The WebOrder system shall send an e-mail to System Administrator regarding any technical queries from customers or sales people.

-- L0 spec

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
  pre  := fun i => i.queryFrom ≠ "" ∧ i.sender = "admin"
  post := fun i o => o.sentTo = "admin@example.com" ∧
                     o.subject = "Technical Query from " ++ i.queryFrom ∧
                     o.body = "Query from: " ++ i.queryFrom ++ "\nSender: " ++ i.sender

example : Spec.pre { queryFrom := "customer1", sender := "admin" } ∧
          Spec.post { queryFrom := "customer1", sender := "admin" }
                    { sentTo := "admin@example.com", subject := "Technical Query from customer1", body := "Query from: customer1\nSender: admin" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sentTo := "admin@example.com",
    subject := "Technical Query from " ++ x.queryFrom,
    body := "Query from: " ++ x.queryFrom ++ "\nSender: " ++ x.sender }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
