import ContractForge
open ContractForge

-- 2.2.4.2b/S1: There must be a means to update the case diagnosis either manually or automatically if the case definition changes during an event.
-- compiles: False · rejects_bad_example: None · checked: False

structure Case where
  diagnosis : String
  eventID   : Nat
  deriving DecidableEq, Repr

structure Input where
  cases    : List Case
  newDiagnosis : String
  eventID  : Nat
  deriving DecidableEq, Repr

structure Output where
  cases    : List Case
  updated  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.eventID > 0
  post := fun i o => (o.updated = true ↔
    ∃ c ∈ i.cases, c.eventID = i.eventID ∧ c.diagnosis ≠ i.newDiagnosis) ∧
    ∀ c ∈ o.cases, (c.diagnosis = i.newDiagnosis ↔ c.eventID = i.eventID) ∧
    o.cases.length = i.cases.length

example : Spec.pre { cases := [{ diagnosis := "flu", eventID := 1 },
                                { diagnosis := "cold", eventID := 2 }],
                     newDiagnosis := "pneumonia", eventID := 1 } ∧
          Spec.post { cases := [{ diagnosis := "pneumonia", eventID := 1 },
                                 { diagnosis := "cold", eventID := 2 }],
                      updated := true, cases := [{ diagnosis := "pneumonia", eventID := 1 },
                                                 { diagnosis := "cold", eventID := 2 }] }
                    { updated := true } := by
  unfold Spec; decide
