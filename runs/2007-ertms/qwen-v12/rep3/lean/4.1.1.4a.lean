import ContractForge
open ContractForge

-- 4.1.1.4a: The trackside shall be able to send information for the calculation of speed profiles.
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  speed : Nat
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  profile : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.speed
  post := fun i o => o.valid = true ↔ 0 < i.speed ∧
                     (o.profile = i.speed * 1000 / 3600)

example : Spec.pre { speed := 60 } ∧ Spec.post { speed := 60 } { valid := false, profile := 16666 } := by
  unfold Spec; decide
