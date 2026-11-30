import ContractForge
open ContractForge

-- 2.4.5: 2.4.5 The network shall provide a mechanism whereby calls may be assigned one of a number of different priority levels. (M)

-- L0 spec

structure Call where
  priority : Nat
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  deriving DecidableEq, Repr

structure Output where
  calls : List Call
  deriving DecidableEq, Repr

def ValidPriority (c : Call) : Bool :=
  0 ≤ c.priority ∧ c.priority ≤ 5

def Spec : Contract Input Output where
  pre  := fun i => i.calls.Nodup ∧ i.calls.all ValidPriority
  post := fun i o => o.calls = i.calls.filter ValidPriority

example : Spec.pre { calls := [{ priority := 3 }, { priority := 4 }] } ∧
          Spec.post { calls := [{ priority := 3 }, { priority := 4 }] }
                    { calls := [{ priority := 3 }, { priority := 4 }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { calls := x.calls.filter ValidPriority }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
