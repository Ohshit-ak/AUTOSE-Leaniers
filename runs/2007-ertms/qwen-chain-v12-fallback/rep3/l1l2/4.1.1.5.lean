import ContractForge
open ContractForge

-- 4.1.1.5: Track to train transmission shall provide the capability to send different speed profiles for specific train categories.

-- L0 spec

structure SpeedProfile where
  category : String
  speeds   : List Nat
  deriving DecidableEq, Repr

structure Input where
  category : String
  speeds   : List Nat
  deriving DecidableEq, Repr

structure Output where
  category : String
  speeds   : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.category ≠ "" ∧ i.speeds.Nodup
  post := fun i o => o.category = i.category ∧
                     (o.speeds = i.speeds ↔ i.category = "Default") ∧
                     (o.speeds ≠ i.speeds ↔ i.category ≠ "Default")

example : Spec.pre { category := "Express", speeds := [100, 120, 150] } ∧ Spec.post { category := "Express", speeds := [100, 120, 150] } { category := "Express", speeds := [] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { category := x.category,
    speeds := if x.category = "Default" then x.speeds else x.speeds }
