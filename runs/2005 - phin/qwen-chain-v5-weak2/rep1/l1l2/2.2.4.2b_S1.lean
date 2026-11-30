import ContractForge
open ContractForge

-- 2.2.4.2b/S1: There must be a means to update the case diagnosis either manually or automatically if the case definition changes during an event.

-- L0 spec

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
  updated  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.newDiagnosis ≠ "" ∧ i.eventID < 10000
  post := fun i o => (o.updated = true ↔
    ∀ c ∈ i.cases, c.eventID = i.eventID →
    (c.diagnosis = i.newDiagnosis ∨
     (c.diagnosis ≠ i.newDiagnosis ∧
      ∃ c' ∈ i.cases, c'.eventID = i.eventID ∧ c'.diagnosis = i.newDiagnosis))) ∧
    (o.cases.length = i.cases.length ∧
     ∀ c ∈ i.cases, c.eventID = i.eventID →
     ∃ c' ∈ o.cases, c'.eventID = i.eventID ∧ (c'.diagnosis = i.newDiagnosis ∨
                                               (c'.diagnosis ≠ i.newDiagnosis ∧
                                                ∃ c'' ∈ i.cases, c''.eventID = i.eventID ∧ c''.diagnosis = i.newDiagnosis)))

example : Spec.pre { cases := [{ diagnosis := "flu", eventID := 1234 }], newDiagnosis := "cold", eventID := 1234 } ∧ Spec.post { cases := [{ diagnosis := "flu", eventID := 1234 }], newDiagnosis := "cold", eventID := 1234 } { cases := [{ diagnosis := "cold", eventID := 1234 }], updated := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { cases := x.cases.map (fun c =>
    if c.eventID = x.eventID then
      { diagnosis := x.newDiagnosis, eventID := c.eventID }
    else
      c),
    updated := decide (∀ c ∈ x.cases, c.eventID = x.eventID →
      (c.diagnosis = x.newDiagnosis ∨
       (c.diagnosis ≠ x.newDiagnosis ∧
        ∃ c' ∈ x.cases, c'.eventID = x.eventID ∧ c'.diagnosis = x.newDiagnosis))) }
