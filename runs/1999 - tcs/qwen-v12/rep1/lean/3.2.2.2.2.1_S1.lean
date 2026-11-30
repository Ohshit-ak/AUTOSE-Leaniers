import ContractForge
open ContractForge

-- 3.2.2.2.2.1/S1: The TCS shall display the current search footprint and the search history of the payload on the map. [SSS157]
-- compiles: False · rejects_bad_example: None · checked: False

structure SearchFootprint where
  coordinates : List (Nat × Nat)
  deriving DecidableEq, Repr

structure SearchHistory where
  coordinates : List (Nat × Nat)
  timestamp   : Nat
  deriving DecidableEq, Repr

structure Input where
  footprint : SearchFootprint
  history   : List SearchHistory
  deriving DecidableEq, Repr

structure Output where
  footprint : SearchFootprint
  history   : List SearchHistory
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.footprint.coordinates.Nodup
  post := fun i o => o.footprint = i.footprint ∧
                     o.history.length ≤ i.history.length ∧
                     (∀ h ∈ o.history, h.coordinates.Nodup) ∧
                     (∀ h1 h2 ∈ o.history, h1.timestamp < h2.timestamp → h1 = h2)

example : Spec.pre { footprint := { coordinates := [(0, 0), (1, 1)] },
                     history := [{ coordinates := [(0, 0), (1, 1)], timestamp := 100 },
                                 { coordinates := [(2, 2)], timestamp := 200 }] } ∧
          Spec.post { footprint := { coordinates := [(0, 0), (1, 1)] },
                      history := [{ coordinates := [(0, 0), (1, 1)], timestamp := 100 },
                                  { coordinates := [(2, 2)], timestamp := 200 }] }
                    { footprint := { coordinates := [(0, 0), (1, 1)] },
                      history := [{ coordinates := [(0, 0), (1, 1)], timestamp := 100 },
                                  { coordinates := [(2, 2)], timestamp := 200 }] } := by
  unfold Spec; decide
