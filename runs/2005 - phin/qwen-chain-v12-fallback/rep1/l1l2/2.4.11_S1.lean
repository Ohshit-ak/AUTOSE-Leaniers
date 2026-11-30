import ContractForge
open ContractForge

-- 2.4.11/S1: Health event data should be aggregated into a centralized data store (i.e., data warehouse) designed specifically to support analysis of events over time.

-- L0 spec

structure Event where
  id          : Nat
  name        : String
  description : String
  date        : String
  location    : String
  severity    : Nat
  deriving DecidableEq, Repr

structure Input where
  events : List Event
  deriving DecidableEq, Repr

structure Output where
  aggregatedEvents : List Event
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.events.Nodup
  post := fun i o => o.aggregatedEvents.Nodup ∧
                     o.aggregatedEvents.length = i.events.length ∧
                     ∀ e ∈ o.aggregatedEvents, ∃ e' ∈ i.events, e.id = e'.id ∧
                     e.name = e'.name ∧ e.description = e'.description ∧
                     e.date = e'.date ∧ e.location = e'.location ∧ e.severity = e'.severity

example : Spec.pre { events := [{ id := 1, name := "flu", description := "influenza", date := "2023-01-01", location := "city", severity := 3 },
                                 { id := 2, name := "flu", description := "influenza", date := "2023-01-02", location := "city", severity := 3 }] } ∧
          Spec.post { events := [{ id := 1, name := "flu", description := "influenza", date := "2023-01-01", location := "city", severity := 3 },
                                  { id := 2, name := "flu", description := "influenza", date := "2023-01-02", location := "city", severity := 3 }] }
                    { aggregatedEvents := [{ id := 1, name := "flu", description := "influenza", date := "2023-01-01", location := "city", severity := 3 },
                                           { id := 2, name := "flu", description := "influenza", date := "2023-01-02", location := "city", severity := 3 }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { aggregatedEvents := x.events.filter (fun e => decide (∃ e' ∈ x.events, e.id = e'.id ∧
                     e.name = e'.name ∧ e.description = e'.description ∧
                     e.date = e'.date ∧ e.location = e'.location ∧ e.severity = e'.severity)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  first
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); (repeat' split) <;> simp_all <;> (first | done | (simp_all; done) | omega | grind | decide))
    | (simp only [Contract.Satisfies, Spec, SpecImpl]; intro x hpre; (try simp only [Spec, SpecImpl] at hpre ⊢); cases x <;> simp_all <;> (repeat' split) <;> (first | done | (simp_all; done) | omega | grind | decide))

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
