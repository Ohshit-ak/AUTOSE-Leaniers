import ContractForge
open ContractForge

-- 5.2.4.4: 5.2.4.4 The Cab radio may be required to set up calls from a number of different sources. Therefore, the radio shall provide a priority function for calls from different sources in order to handle contention for the radio. (M)
-- compiles: False · rejects_bad_example: None · checked: False

structure CallSource where
  id : Nat
  priority : Nat
  deriving DecidableEq, Repr

structure Input where
  sources : List CallSource
  deriving DecidableEq, Repr

structure Output where
  selectedSource : CallSource
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.sources.Nodup
  post := fun i o => o.selectedSource ∈ i.sources ∧
                     (o.selectedSource.priority = i.sources.max (·.priority) ↔
                      i.sources.any (fun s => s.priority = i.sources.max (·.priority)))

example : Spec.pre { sources := [{ id := 1, priority := 5 }, { id := 2, priority := 3 }] } ∧
          Spec.post { sources := [{ id := 1, priority := 5 }, { id := 2, priority := 3 }] }
                    { selectedSource := { id := 1, priority := 5 } } := by
  unfold Spec; decide
