import ContractForge
open ContractForge

-- 2.4.11/S1: Health event data should be aggregated into a centralized data store (i.e., data warehouse) designed specifically to support analysis of events over time.
-- compiles: True · rejects_bad_example: True · checked: True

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
                     e.date = e'.date ∧ e.location = e'.location ∧ e.severity = e'.severity ∧
                     o.aggregatedEvents ≠ i.events

example : Spec.pre { events := [] } ∧ Spec.post { events := [] } { aggregatedEvents := [] } := by
  unfold Spec; decide
