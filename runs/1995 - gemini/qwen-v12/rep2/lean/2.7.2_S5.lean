import ContractForge
open ContractForge

-- 2.7.2/S5: The system design, if it does not include a scheduler, should specifically allow for its future implementation.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  queue : List String
  allowScheduler : Bool
  deriving DecidableEq, Repr

structure Output where
  queue : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.allowScheduler
  post := fun i o => 
    if i.allowScheduler then
      o.queue = i.queue
    else
      o.queue = [] ∧
      (o.queue = [] ↔ i.queue = [])

example : Spec.pre { queue := ["item1", "item2"], allowScheduler := true } ∧ Spec.post { queue := ["item1", "item2"], allowScheduler := true } { queue := ["item1", "item2"] } := by
  unfold Spec; decide
