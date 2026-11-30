import ContractForge
open ContractForge

-- 8.3.5/S1: The duration of each tone (see 8.3.2 and 8.3.4) added in the voice channel, shall be 70ms ± 5ms, and there shall be a minimum gap of 65ms between each tone.

-- L0 spec

structure Input where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.elapsedMicros ≤ 70000 ∧ o.elapsedMicros ≤ 5000 ∧ o.elapsedMicros ≤ 65000 ∧
                      (o.elapsedMicros = 70000 ↔ 69500 < i.elapsedMicros ∧ i.elapsedMicros ≤ 70500) ∧
                      (o.elapsedMicros = 5000 ↔ 49500 < i.elapsedMicros ∧ i.elapsedMicros ≤ 50500) ∧
                      (o.elapsedMicros = 65000 ↔ 64500 < i.elapsedMicros ∧ i.elapsedMicros ≤ 65500)

example : Spec.pre { elapsedMicros := 0 } ∧ Spec.post { elapsedMicros := 0 } { elapsedMicros := 0 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { elapsedMicros := if 69500 < x.elapsedMicros ∧ x.elapsedMicros ≤ 70500 then 70000 else if 49500 < x.elapsedMicros ∧ x.elapsedMicros ≤ 50500 then 5000 else if 64500 < x.elapsedMicros ∧ x.elapsedMicros ≤ 65500 then 65000 else 0 }
