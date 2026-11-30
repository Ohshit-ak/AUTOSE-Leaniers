import ContractForge
open ContractForge

-- 2.4.11/S1: Health event data should be aggregated into a centralized data store (i.e., data warehouse) designed specifically to support analysis of events over time.
-- compiles: True · rejects_bad_example: None · checked: True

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
