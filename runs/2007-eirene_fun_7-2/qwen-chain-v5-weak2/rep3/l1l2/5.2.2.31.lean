import ContractForge
open ContractForge

-- 5.2.2.31: 5.2.2.31 The lead driver shall be able to terminate the entire call. (M)

-- L0 spec

structure Call where
  leadDriver : Bool
  duration  : Nat
  deriving DecidableEq, Repr

structure Input where
  leadDriver : Bool
  duration   : Nat
  deriving DecidableEq, Repr

structure Output where
  terminated : Bool
  duration   : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.leadDriver
  post := fun i o => o.terminated = true ↔ i.leadDriver

example : Spec.pre { leadDriver := true, duration := 10 } ∧
          Spec.post { leadDriver := true, duration := 10 }
                    { terminated := true, duration := 10 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { terminated := decide (x.leadDriver),
    duration := x.duration }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
