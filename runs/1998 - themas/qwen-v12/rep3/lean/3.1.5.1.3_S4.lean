import ContractForge
open ContractForge

-- 3.1.5.1.3/S4: If the maximum number of heating or cooling units is already running, the request will be added to a LIFO queue.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  maxRunning : Nat
  running    : List Nat
  request    : Nat
  deriving DecidableEq, Repr

structure Output where
  queue     : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.maxRunning > 0
  post := fun i o => (o.queue = i.running ++ [i.request] ↔
    i.running.length = i.maxRunning) ∧
                     (o.queue = [i.request] ++ i.running ↔
    i.running.length < i.maxRunning)

example : Spec.pre { maxRunning := 3, running := [1, 2, 3], request := 4 } ∧
          Spec.post { maxRunning := 3, running := [1, 2, 3], request := 4 }
                    { queue := [1, 2, 3, 4] } := by
  unfold Spec; decide

example : Spec.pre { maxRunning := 3, running := [1, 2], request := 3 } ∧
          Spec.post { maxRunning := 3, running := [1, 2], request := 3 }
                    { queue := [3, 1, 2] } := by
  unfold Spec; decide
