import ContractForge
open ContractForge

-- 12.2.3: 12.2.3 If a message is safety related, the safety mechanisms will be included at the application level and do not concern the EIRENE system. (I)
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  message : String
  safetyRelated : Bool
  deriving DecidableEq, Repr

structure Output where
  safetyMechanismsIncluded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.safetyRelated = true
  post := fun i o => (o.safetyMechanismsIncluded = true ↔ i.message = "emergency stop" ∧ i.safetyRelated = true) ∧
                     (o.safetyMechanismsIncluded = false ↔ (i.message ≠ "emergency stop" ∨ i.safetyRelated = false))

example : Spec.pre { message := "emergency stop", safetyRelated := true } ∧
          Spec.post { message := "emergency stop", safetyRelated := true }
                    { safetyMechanismsIncluded := true } := by
  unfold Spec; decide
