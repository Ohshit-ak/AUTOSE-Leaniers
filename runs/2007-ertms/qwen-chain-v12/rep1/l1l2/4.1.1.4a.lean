import ContractForge
open ContractForge

-- 4.1.1.4a: The trackside shall be able to send information for the calculation of speed profiles.

-- L0 spec

structure Input where
  speed : Nat
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  profile : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.speed > 0
  post := fun i o => o.valid = true ∧
                     o.profile.length = 10 ∧
                     o.profile.all (fun p => 0 ≤ p) ∧
                     o.profile.sum = i.speed

example : Spec.pre { speed := 50 } ∧
          Spec.post { speed := 50 }
                    { valid := true, profile := [5, 5, 5, 5, 5, 5, 5, 5, 5, 5] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { valid := true,
    profile := List.repeat (x.speed / 10) (x.speed % 10) ++ List.repeat (x.speed / 10) 10 - (x.speed % 10) }
