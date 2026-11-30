import ContractForge
open ContractForge

-- 2.6.3.1/S1: The Development Team shall perform weekly integrations of the [SYSTEM NAME] system and deploy these system updates to the Staging environment.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  week : Nat
  deriving DecidableEq, Repr

structure Output where
  deployed : Bool
  week : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.week % 1 = 0
  post := fun i o => o.deployed = true ∧
                     (i.week = 0 → o.week = i.week) ∧
                     (i.week ≠ 0 → o.week = i.week + 1)

example : Spec.pre { week := 0 } ∧ Spec.post { week := 0 } { deployed := true, week := 0 } := by
  unfold Spec; decide
