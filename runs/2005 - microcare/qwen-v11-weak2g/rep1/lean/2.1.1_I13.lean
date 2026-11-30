import ContractForge
open ContractForge

-- 2.1.1/I13: To understand the satisfaction of client the MSIU Admin team will get client feedback from some of the clients and send those documents to field office to enter those into database.
-- compiles: True · rejects_bad_example: True · checked: True

structure ClientFeedback where
  clientName : String
  feedback   : String
  deriving DecidableEq, Repr

structure Input where
  clients : List ClientFeedback
  sampleSize : Nat
  deriving DecidableEq, Repr

structure Output where
  fieldOfficeEntries : List ClientFeedback
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.sampleSize ≤ i.clients.length
  post := fun i o => o.fieldOfficeEntries.length = i.sampleSize ∧
                     (∀ f ∈ o.fieldOfficeEntries, f ∈ i.clients ∧
                      f.clientName = f.clientName ∧
                      f.feedback = f.feedback) ∧
                     (o.fieldOfficeEntries.Nodup ↔ i.sampleSize ≤ i.clients.length)

example : Spec.pre { clients := [{ clientName := "Client1", feedback := "Good" }, { clientName := "Client2", feedback := "Bad" }], sampleSize := 2 } ∧ Spec.post { clients := [{ clientName := "Client1", feedback := "Good" }, { clientName := "Client2", feedback := "Bad" }], sampleSize := 2 } { fieldOfficeEntries := [{ clientName := "Client1", feedback := "Good" }, { clientName := "Client2", feedback := "Bad" }] } := by
  unfold Spec; decide
