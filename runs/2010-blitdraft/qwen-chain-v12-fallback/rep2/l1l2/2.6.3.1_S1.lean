import ContractForge
open ContractForge

-- 2.6.3.1/S1: The Development Team shall perform weekly integrations of the [SYSTEM NAME] system and deploy these system updates to the Staging environment.

-- L0 spec

structure SystemStatus where
  version : Nat
  deployed : Bool
  deriving DecidableEq, Repr

structure Input where
  version : Nat
  deploying : Bool
  deriving DecidableEq, Repr

structure Output where
  version : Nat
  deployed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.version > 0 ∧ i.deploying
  post := fun i o => o.version = i.version ∧
                     o.deployed = true

example : Spec.pre { version := 1, deploying := true } ∧
          Spec.post { version := 1, deploying := true }
                    { version := 1, deployed := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { version := x.version,
    deployed := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
