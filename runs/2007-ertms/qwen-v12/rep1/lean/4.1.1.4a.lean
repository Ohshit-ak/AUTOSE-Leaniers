import ContractForge
open ContractForge

-- 4.1.1.4a: The trackside shall be able to send information for the calculation of speed profiles.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  speed : Nat
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  profile : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.speed > 0
  post := fun i o => o.valid = true ∧
                     o.profile.length = 10 ∧
                     o.profile.all (fun p => 0 ≤ p) ∧
                     o.profile.sum = i.speed

example : Spec.pre { speed := 50 } ∧
          Spec.post { speed := 50 }
                    { valid := true, profile := [5, 5, 5, 5, 5, 5, 5, 5, 5, 5] } := by
  unfold Spec; decide
