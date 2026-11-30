import ContractForge
open ContractForge

-- 3.1.6.3/S5: In order to provide an operational history and statistical reports, this process shall generate an event each time a change is made to the status of a heating or cooling unit.
-- compiles: True · rejects_bad_example: True · checked: True

structure StatusChange where
  unitId   : Nat
  status   : String
  timestamp : Nat
  deriving DecidableEq, Repr

structure Input where
  units : List StatusChange
  deriving DecidableEq, Repr

structure Output where
  events : List StatusChange
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.units.Nodup
  post := fun i o => o.events.length = i.units.length ∧
                     (∀ e ∈ o.events, ∃ u ∈ i.units, e.unitId = u.unitId ∧
                      e.status ≠ u.status ∧ e.timestamp > u.timestamp)

example : Spec.pre { units := [] } ∧ Spec.post { units := [] } { events := [] } := by
  unfold Spec; decide
