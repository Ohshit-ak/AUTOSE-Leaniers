import ContractForge
open ContractForge

-- 2.1.1/I13: To understand the satisfaction of client the MSIU Admin team will get client feedback from some of the clients and send those documents to field office to enter those into database.

-- L0 spec

structure ClientFeedback where
  clientName : String
  feedback   : String
  deriving DecidableEq, Repr

structure Input where
  clients   : List ClientFeedback
  numClients : Nat
  deriving DecidableEq, Repr

structure Output where
  enteredFeedback : List ClientFeedback
  numEntered     : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.numClients ∧ i.clients.Nodup
  post := fun i o => o.numEntered = i.numClients ∧
                     (o.enteredFeedback.length = i.numClients ∧
                      ∀ f ∈ o.enteredFeedback, f ∈ i.clients ∧ f.clientName ≠ "")

example : Spec.pre { clients := [{ clientName := "Client1", feedback := "Good" },
                                  { clientName := "Client2", feedback := "Great" }],
                     numClients := 2 } ∧
          Spec.post { clients := [{ clientName := "Client1", feedback := "Good" },
                                   { clientName := "Client2", feedback := "Great" }],
                      numClients := 2 }
                    { enteredFeedback := [{ clientName := "Client1", feedback := "Good" },
                                          { clientName := "Client2", feedback := "Great" }],
                      numEntered := 2 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { enteredFeedback := x.clients.filter (fun f => f.clientName ≠ ""),
    numEntered := x.numClients }
