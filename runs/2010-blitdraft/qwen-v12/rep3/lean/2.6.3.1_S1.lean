import ContractForge
open ContractForge

-- 2.6.3.1/S1: The Development Team shall perform weekly integrations of the [SYSTEM NAME] system and deploy these system updates to the Staging environment.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  version : Nat
  date    : Nat
  deriving DecidableEq, Repr

structure Output where
  version : Nat
  date    : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.version = i.version ∧ o.date = i.date + 1

example : Spec.pre { version := 1, date := 1 } ∧
          Spec.post { version := 1, date := 1 }
                    { version := 1, date := 2 } := by
  unfold Spec; decide
