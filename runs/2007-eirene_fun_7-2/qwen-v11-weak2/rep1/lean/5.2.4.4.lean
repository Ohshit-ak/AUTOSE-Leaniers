import ContractForge
open ContractForge

-- 5.2.4.4: 5.2.4.4 The Cab radio may be required to set up calls from a number of different sources. Therefore, the radio shall provide a priority function for calls from different sources in order to handle contention for the radio. (M)
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  calls : List String
  deriving DecidableEq, Repr

structure Output where
  selectedCall : String
  priority     : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.calls.length > 0
  post := fun i o => 
    o.selectedCall ∈ i.calls ∧
    (o.priority = 0 ↔ o.selectedCall = i.calls.head) ∧
    (o.priority = 1 ↔ o.selectedCall = i.calls.head.next) ∧
    (o.priority = 2 ↔ o.selectedCall = i.calls.head.next.next) ∧
    -- Add more priorities as needed
    (o.priority = i.calls.length - 1 ↔ o.selectedCall = i.calls.last)

example : Spec.pre { calls := ["call1", "call2", "call3"] } ∧
          Spec.post { calls := ["call1", "call2", "call3"] }
                    { selectedCall := "call1", priority := 0 } := by
  unfold Spec; decide
