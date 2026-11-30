import ContractForge
open ContractForge

-- 5.4.2: 5.4.2 Radio equipment installed in a drivers Cab shall not obstruct the drivers vision or otherwise hinder the safe driving of the train. (M)
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  cabVision : Nat
  radioObstruction : Nat
  deriving DecidableEq, Repr

structure Output where
  safeToDrive : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cabVision ≥ 5 ∧ i.radioObstruction ≤ 5
  post := fun i o => o.safeToDrive = true ↔
    (i.cabVision - i.radioObstruction ≥ 5)

example : Spec.pre { cabVision := 10, radioObstruction := 3 } ∧
          Spec.post { cabVision := 10, radioObstruction := 3 }
                    { safeToDrive := true } := by
  unfold Spec; decide
