import ContractForge
open ContractForge

-- 3.10.1.6: Once received onboard the national values shall remain valid even if the onboard equipment is switched off
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  nationalValues : String
  onboardEquipment : Bool
  deriving DecidableEq, Repr

structure Output where
  nationalValues : String
  onboardEquipment : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.onboardEquipment = true
  post := fun i o => o.nationalValues = i.nationalValues ∧
                     o.onboardEquipment = i.onboardEquipment

example : Spec.pre { nationalValues := "values", onboardEquipment := true } ∧ Spec.post { nationalValues := "values", onboardEquipment := true } { nationalValues := "values", onboardEquipment := true } := by
  unfold Spec; decide
