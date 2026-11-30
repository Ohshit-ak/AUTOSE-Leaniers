import ContractForge
open ContractForge

-- 2.7.2/S5: The system design, if it does not include a scheduler, should specifically allow for its future implementation.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { queue := if x.allowScheduler then x.queue else [] }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
