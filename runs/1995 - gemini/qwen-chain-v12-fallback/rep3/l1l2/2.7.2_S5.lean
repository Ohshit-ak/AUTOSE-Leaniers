import ContractForge
open ContractForge

-- 2.7.2/S5: The system design, if it does not include a scheduler, should specifically allow for its future implementation.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { queue := x.queue }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
