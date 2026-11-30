import ContractForge
open ContractForge

-- 12.2.3: 12.2.3 If a message is safety related, the safety mechanisms will be included at the application level and do not concern the EIRENE system. (I)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  isSafetyRelated : Bool
  message         : String
  deriving DecidableEq, Repr

structure Output where
  applicationLevel : Bool
  eirenneSystem    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isSafetyRelated
  post := fun i o => (o.applicationLevel = true ↔ i.isSafetyRelated) ∧
                     (o.eirenneSystem = false)

example : Spec.pre { isSafetyRelated := true, message := "safety related message" } ∧
          Spec.post { isSafetyRelated := true, message := "safety related message" }
                    { applicationLevel := true, eirenneSystem := false } := by
  unfold Spec; decide
