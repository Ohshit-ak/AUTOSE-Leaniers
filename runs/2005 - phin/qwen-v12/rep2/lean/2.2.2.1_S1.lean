import ContractForge
open ContractForge

-- 2.2.2.1/S1: When a health event is investigated, it must be assigned an event identifier (i.e., Event ID) that is unique within the jurisdiction.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  eventIdentifier : String
  jurisdiction    : String
  deriving DecidableEq, Repr

structure Output where
  eventIdentifier : String
  jurisdiction    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.eventIdentifier ≠ ""
  post := fun i o => o.eventIdentifier = i.eventIdentifier ∧
                     o.jurisdiction = i.jurisdiction ∧
                     o.eventIdentifier.Nodup

example : Spec.pre { eventIdentifier := "HE12345", jurisdiction := "NY" } ∧
          Spec.post { eventIdentifier := "HE12345", jurisdiction := "NY" }
                    { eventIdentifier := "HE12345", jurisdiction := "NY" } := by
  unfold Spec; decide
