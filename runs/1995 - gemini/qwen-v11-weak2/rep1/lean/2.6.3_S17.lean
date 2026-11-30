import ContractForge
open ContractForge

-- 2.6.3/S17: However it must be recognized that:
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  visitorID : Nat
  instrumentID : Nat
  deriving DecidableEq, Repr

structure Output where
  recognized : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.visitorID ≠ 0 ∧ i.instrumentID ≠ 0
  post := fun i o => (o.recognized = true ↔
    i.visitorID = i.instrumentID) ∧
    (o.recognized = false → o.message = "Visitor and instrument IDs do not match.")

example : Spec.pre { visitorID := 1, instrumentID := 1 } ∧
          Spec.post { visitorID := 1, instrumentID := 1 }
                    { recognized := true, message := "" } := by
  unfold Spec; decide
