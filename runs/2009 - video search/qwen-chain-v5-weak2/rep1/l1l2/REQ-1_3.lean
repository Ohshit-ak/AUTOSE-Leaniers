import ContractForge
open ContractForge

-- REQ-1#3: Query times will take no longer than 5 seconds to any website.

-- L0 spec

structure Input where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.elapsedMicros ≤ 5000000 ∧
                     (o.elapsedMicros = i.elapsedMicros ∨
                      i.elapsedMicros = 0 ∧ o.elapsedMicros ≤ 5000000)

example : Spec.pre { elapsedMicros := 0 } ∧
          Spec.post { elapsedMicros := 0 } { elapsedMicros := 4999999 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { elapsedMicros := if x.elapsedMicros ≤ 5000000 then x.elapsedMicros else 5000000 }
