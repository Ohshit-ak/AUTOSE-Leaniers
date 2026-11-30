import ContractForge
open ContractForge

-- 2.4.11/S1: Health event data should be aggregated into a centralized data store (i.e., data warehouse) designed specifically to support analysis of events over time.

-- L0 spec

structure Event where
  id         : Nat
  date       : Nat  -- in days since a fixed start date
  location   : String
  severity   : Nat
  description: String
  deriving DecidableEq, Repr

structure Input where
  events : List Event
  deriving DecidableEq, Repr

structure Output where
  aggregatedEvents : List Event
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.events.Nodup
  post := fun i o => o.aggregatedEvents.length = i.events.length ∧
                     o.aggregatedEvents.all (fun e => ∃ e' ∈ i.events, e.id = e'.id ∧
                     e.date = e'.date ∧ e.location = e'.location ∧ e.severity = e'.severity ∧
                     e.description = e'.description)

example : Spec.pre { events := [{ id := 1, date := 10, location := "A", severity := 3, description := "Event A" },
                                { id := 2, date := 15, location := "B", severity := 2, description := "Event B" }] } ∧
          Spec.post { events := [{ id := 1, date := 10, location := "A", severity := 3, description := "Event A" },
                                  { id := 2, date := 15, location := "B", severity := 2, description := "Event B" }] }
                    { aggregatedEvents := [{ id := 1, date := 10, location := "A", severity := 3, description := "Event A" },
                                           { id := 2, date := 15, location := "B", severity := 2, description := "Event B" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { aggregatedEvents := x.events }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
