import ContractForge
open ContractForge

-- 2.2.4.2b/S1: There must be a means to update the case diagnosis either manually or automatically if the case definition changes during an event.
-- compiles: True · rejects_bad_example: True · checked: True

structure Case where
  diagnosis : String
  eventID   : Nat
  deriving DecidableEq, Repr

structure Input where
  cases     : List Case
  newDiagnosis : String
  eventID   : Nat
  deriving DecidableEq, Repr

structure Output where
  cases     : List Case
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.newDiagnosis ≠ "" ∧ i.eventID ≠ 0
  post := fun i o => o.cases.length = i.cases.length ∧
                     ∀ c ∈ o.cases, (c.diagnosis = i.newDiagnosis ↔
                                      ∃ ic ∈ i.cases, ic.eventID = i.eventID ∧ ic.diagnosis = c.diagnosis)

example : Spec.pre { cases := [], newDiagnosis := "covid", eventID := 1 } ∧ Spec.post { cases := [], newDiagnosis := "covid", eventID := 1 } { cases := [] } := by
  unfold Spec; decide
