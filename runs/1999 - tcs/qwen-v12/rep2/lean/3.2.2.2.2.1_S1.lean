import ContractForge
open ContractForge

-- 3.2.2.2.2.1/S1: The TCS shall display the current search footprint and the search history of the payload on the map. [SSS157]
-- compiles: True · rejects_bad_example: True · checked: True

structure Point where
  lat : Nat
  lon : Nat
  deriving DecidableEq, Repr

structure SearchFootprint where
  points : List Point
  deriving DecidableEq, Repr

structure SearchHistory where
  entries : List Point
  deriving DecidableEq, Repr

structure MapData where
  footprint : SearchFootprint
  history   : SearchHistory
  deriving DecidableEq, Repr

structure Input where
  footprint : SearchFootprint
  history   : SearchHistory
  deriving DecidableEq, Repr

structure Output where
  footprint : SearchFootprint
  history   : SearchHistory
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.footprint.points.Nodup ∧ i.history.entries.Nodup
  post := fun i o => o.footprint = i.footprint ∧
                     o.history = i.history

example : Spec.pre { footprint := { points := [{ lat := 1, lon := 1 }, { lat := 2, lon := 2 }] },
                     history := { entries := [{ lat := 1, lon := 1 }, { lat := 3, lon := 3 }] } } ∧
          Spec.post { footprint := { points := [{ lat := 1, lon := 1 }, { lat := 2, lon := 2 }] },
                      history := { entries := [{ lat := 1, lon := 1 }, { lat := 3, lon := 3 }] } }
                    { footprint := { points := [{ lat := 1, lon := 1 }, { lat := 2, lon := 2 }] },
                      history := { entries := [{ lat := 1, lon := 1 }, { lat := 3, lon := 3 }] } } := by
  unfold Spec; decide
