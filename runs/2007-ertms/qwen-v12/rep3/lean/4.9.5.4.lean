import ContractForge
open ContractForge

-- 4.9.5.4: The driver shall be able to confirm the train integrity to the RBC manually. The confirmation requires the train to be stationary.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  trainStationary : Bool
  deriving DecidableEq, Repr

structure Output where
  integrityConfirmed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainStationary
  post := fun i o => o.integrityConfirmed = true

example : Spec.pre { trainStationary := true } ∧
          Spec.post { trainStationary := true } { integrityConfirmed := true } := by
  unfold Spec; decide
