import ContractForge
open ContractForge

-- 7.2.3.9: 7.2.3.9 When the mobile changes network automatically, a visual and audible indication shall be given. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  networkChanged : Bool
  visualIndication : Bool
  audibleIndication : Bool
  deriving DecidableEq, Repr

structure Output where
  visualIndication : Bool
  audibleIndication : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.networkChanged = true
  post := fun i o =>
    o.visualIndication = true ∧
    o.audibleIndication = true

example : Spec.pre { networkChanged := true, visualIndication := false, audibleIndication := false } ∧
          Spec.post { networkChanged := true, visualIndication := false, audibleIndication := false }
                    { visualIndication := true, audibleIndication := true } := by
  unfold Spec; decide
