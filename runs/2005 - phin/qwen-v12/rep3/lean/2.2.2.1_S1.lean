import ContractForge
open ContractForge

-- 2.2.2.1/S1: When a health event is investigated, it must be assigned an event identifier (i.e., Event ID) that is unique within the jurisdiction.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  eventIdentifier : String
  jurisdiction    : String
  deriving DecidableEq, Repr

structure Output where
  eventIdentifier : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.eventIdentifier ≠ "" ∧
                  i.eventIdentifier.toList.all (fun c => c.isAlphanum) = true
  post := fun i o => o.eventIdentifier = i.eventIdentifier ∧
                     (o.eventIdentifier.length = i.eventIdentifier.length) ∧
                     (i.eventIdentifier.toList.all (fun c => c.isAlphanum) = true)

example : Spec.pre { eventIdentifier := "HE1234", jurisdiction := "NY" } ∧
          Spec.post { eventIdentifier := "HE1234", jurisdiction := "NY" }
                    { eventIdentifier := "HE1234" } := by
  unfold Spec; decide
