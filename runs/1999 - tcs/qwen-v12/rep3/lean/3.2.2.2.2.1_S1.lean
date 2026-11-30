import ContractForge
open ContractForge

-- 3.2.2.2.2.1/S1: The TCS shall display the current search footprint and the search history of the payload on the map. [SSS157]
-- compiles: True · rejects_bad_example: True · checked: True

structure SearchFootprint where
  footprint : String
  deriving DecidableEq, Repr

structure SearchHistory where
  history : List String
  deriving DecidableEq, Repr

structure Payload where
  footprint : SearchFootprint
  history   : SearchHistory
  deriving DecidableEq, Repr

structure Input where
  payload : Payload
  deriving DecidableEq, Repr

structure Output where
  footprint : SearchFootprint
  history   : SearchHistory
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.footprint = i.payload.footprint ∧
                     o.history = i.payload.history

example : Spec.pre { payload := { footprint := { footprint := "footprint1" },
                                   history := { history := ["history1", "history2"] } } } ∧
          Spec.post { payload := { footprint := { footprint := "footprint1" },
                                   history := { history := ["history1", "history2"] } } }
                    { footprint := { footprint := "footprint1" }, history := { history := ["history1", "history2"] } } := by
  unfold Spec; decide
