import ContractForge
open ContractForge

-- 3.3.4/S1: There is a quality of service requirement for handover executions (eg a break of 10s would clearly be unacceptable to the user). 300ms represents our current best estimate of the QoS figure, although this will need to be confirmed through user trials.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.elapsedMicros ≤ 300000 ∧
                     (o.elapsedMicros = i.elapsedMicros + 100000 ∨
                      o.elapsedMicros = i.elapsedMicros)

example : Spec.pre { elapsedMicros := 200000 } ∧
          Spec.post { elapsedMicros := 200000 } { elapsedMicros := 300000 } := by
  unfold Spec; decide
