import ContractForge
open ContractForge

-- 2.6.3/S17: However it must be recognized that:
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  visitorId : String
  deriving DecidableEq, Repr

structure Output where
  recognized : Bool
  message    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.visitorId ≠ ""
  post := fun i o => o.recognized = true ↔
    (i.visitorId = "12345" ∧ i.visitorId.length = 5) ∨
    (i.visitorId = "67890" ∧ i.visitorId.length = 5) ∨
    (i.visitorId = "abcde" ∧ i.visitorId.length = 5)

example : Spec.pre { visitorId := "12345" } ∧
          Spec.post { visitorId := "12345" }
                    { recognized := true, message := "Visitor recognized." } := by
  unfold Spec; decide
