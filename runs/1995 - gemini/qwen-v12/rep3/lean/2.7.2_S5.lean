import ContractForge
open ContractForge

-- 2.7.2/S5: The system design, if it does not include a scheduler, should specifically allow for its future implementation.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  queue : List String
  allowFutureScheduler : Bool
  deriving DecidableEq, Repr

structure Output where
  queue : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.queue.Nodup ∧ i.allowFutureScheduler
  post := fun i o => o.queue = i.queue ∧
                     (if i.allowFutureScheduler then o.queue.Nodup else o.queue = [])

example : Spec.pre { queue := ["task1", "task2", "task3"], allowFutureScheduler := true } ∧
          Spec.post { queue := ["task1", "task2", "task3"], allowFutureScheduler := true }
                    { queue := ["task1", "task2", "task3"] } := by
  unfold Spec; decide
