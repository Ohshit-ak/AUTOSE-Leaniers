import ContractForge
open ContractForge

-- 13.2.2.3: 13.2.2.3 If the system is not able to connect the call, the system shall automatically keep trying to connect the call for 30 seconds. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.elapsedMicros ≤ 30000000 ∧
                     (o.elapsedMicros = i.elapsedMicros + 1000000 → o.elapsedMicros ≤ 30000000)

example : Spec.pre { elapsedMicros := 0 } ∧
          Spec.post { elapsedMicros := 0 } { elapsedMicros := 1000000 } := by
  unfold Spec; decide
