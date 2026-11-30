import ContractForge
open ContractForge

-- 2.6.3.1/S1: The Development Team shall perform weekly integrations of the [SYSTEM NAME] system and deploy these system updates to the Staging environment.

-- L0 spec

structure Input where
  week : Nat
  deriving DecidableEq, Repr

structure Output where
  deployed : Bool
  week : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.week % 1 = 0
  post := fun i o => o.deployed = true ∧
                     (i.week = 0 → o.week = i.week) ∧
                     (i.week ≠ 0 → o.week = i.week + 1)

example : Spec.pre { week := 0 } ∧ Spec.post { week := 0 } { deployed := true, week := 0 } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { deployed := true,
    week := if x.week = 0 then x.week else if x.week ≠ 0 then x.week + 1 else 0 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
