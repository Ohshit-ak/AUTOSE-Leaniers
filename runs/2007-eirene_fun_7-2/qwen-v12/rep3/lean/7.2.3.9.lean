import ContractForge
open ContractForge

-- 7.2.3.9: 7.2.3.9 When the mobile changes network automatically, a visual and audible indication shall be given. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  mobileNetwork : String
  deriving DecidableEq, Repr

structure Output where
  visualIndication : Bool
  audibleIndication : Bool
  newNetwork : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mobileNetwork ≠ ""
  post := fun i o => o.visualIndication = true ∧
                     o.audibleIndication = true ∧
                     o.newNetwork ≠ i.mobileNetwork

example : Spec.pre { mobileNetwork := "Network A" } ∧
          Spec.post { mobileNetwork := "Network A" }
                    { visualIndication := true, audibleIndication := true, newNetwork := "Network B" } := by
  unfold Spec; decide
