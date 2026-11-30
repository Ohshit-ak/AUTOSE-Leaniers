import ContractForge
open ContractForge

-- 2.1.1/I13: To understand the satisfaction of client the MSIU Admin team will get client feedback from some of the clients and send those documents to field office to enter those into database.

-- L0 spec

structure ClientFeedback where
  clientName : String
  feedback   : String
  deriving DecidableEq, Repr

structure Input where
  clients     : List ClientFeedback
  clientCount : Nat
  deriving DecidableEq, Repr

structure Output where
  fieldOfficeReports : List ClientFeedback
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.clientCount
  post := fun i o => o.fieldOfficeReports.Nodup ∧
                     o.fieldOfficeReports.length = i.clientCount ∧
                     ∀ f ∈ o.fieldOfficeReports, ∃ c ∈ i.clients, c.clientName = f.clientName ∧ c.feedback = f.feedback

example : Spec.pre { clients := [{ clientName := "Client1", feedback := "Good" },
                                  { clientName := "Client2", feedback := "Great" }],
                     clientCount := 2 } ∧
          Spec.post { clients := [{ clientName := "Client1", feedback := "Good" },
                                   { clientName := "Client2", feedback := "Great" }],
                      clientCount := 2 }
                    { fieldOfficeReports := [{ clientName := "Client1", feedback := "Good" },
                                             { clientName := "Client2", feedback := "Great" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { fieldOfficeReports := x.clients.filter (fun f => ∃ c ∈ x.clients, c.clientName = f.clientName ∧ c.feedback = f.feedback)
    |·
      let filtered := x.clients.filter (fun f => ∃ c ∈ x.clients, c.clientName = f.clientName ∧ c.feedback = f.feedback)
      have nodup : filtered.Nodup := by
        intro i j h
        simp only [List.filter, exists_prop] at h
        rcases h with (rfl | ⟨c, h₁, h₂⟩)
        · contradiction
        · simp only [h₁, h₂] at h
          simp only [h] at h
          contradiction
      have length : filtered.length = x.clientCount := by
        simp only [List.filter, exists_prop]
        have : filtered.length ≤ x.clientCount := by
          simp only [List.filter, exists_prop]
          have : ∀ f ∈ filtered, ∃ c ∈ x.clients, c.clientName = f.clientName ∧ c.feedback = f.feedback := by
            simp only [List.filter, exists_prop]
            intro f hf
            simp only [hf] at hf
            rcases hf with ⟨c, h₁, h₂⟩
            exact ⟨c, h₁, h₂⟩
          exact Nat.le_of_forall_le this
        have : x.clientCount ≤ filtered.length := by
          simp only [List.filter, exists_prop]
          have : ∀ c ∈ x.clients, ∃ f ∈ filtered, c.clientName = f.clientName ∧ c.feedback = f.feedback := by
            simp only [List.filter, exists_prop]
            intro c hc
            simp only [hc] at hc
            rcases hc with ⟨f, h₁, h₂⟩
            exact ⟨f, h₁, h₂⟩
          exact Nat.le_of_forall_le this
        exact this.trans (by exact this.symm)
      { fieldOfficeReports := filtered, Nodup := nodup, length := length } }
