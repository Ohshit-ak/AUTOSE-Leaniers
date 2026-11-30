import ContractForge
open ContractForge

-- 3.10.1.6: Once received onboard the national values shall remain valid even if the onboard equipment is switched off
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  nationalValues : String
  onboard        : Bool
  deriving DecidableEq, Repr

structure Output where
  nationalValues : String
  onboard        : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.onboard
  post := fun i o => o.onboard = i.onboard ∧ o.nationalValues = i.nationalValues

example : Spec.pre { nationalValues := "12345", onboard := true } ∧
          Spec.post { nationalValues := "12345", onboard := true }
                    { nationalValues := "12345", onboard := true } := by
  unfold Spec; decide
