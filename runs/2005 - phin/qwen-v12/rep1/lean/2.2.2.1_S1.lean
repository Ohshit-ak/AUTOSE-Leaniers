import ContractForge
open ContractForge

-- 2.2.2.1/S1: When a health event is investigated, it must be assigned an event identifier (i.e., Event ID) that is unique within the jurisdiction.
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  eventIdentifier : String
  jurisdiction    : String
  deriving DecidableEq, Repr

structure Output where
  eventIdentifier : String
  jurisdiction    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.eventIdentifier ≠ "" ∧
                  i.eventIdentifier.length = 10 ∧
                  i.eventIdentifier.toList.all (·.isDigit) = true
  post := fun i o => o.eventIdentifier = i.eventIdentifier ∧
                     o.jurisdiction = i.jurisdiction

example : Spec.pre { eventIdentifier := "1234567890", jurisdiction := "J123" } ∧
          Spec.post { eventIdentifier := "1234567890", jurisdiction := "J123" }
                    { eventIdentifier := "1234567890", jurisdiction := "J123" } := by
  unfold Spec; decide
