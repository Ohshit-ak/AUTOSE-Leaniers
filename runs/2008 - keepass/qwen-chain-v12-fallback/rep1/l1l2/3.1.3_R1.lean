import ContractForge
open ContractForge

-- 3.1.3/R1: REQ-1: KeePass must be downloaded and installed

-- L0 spec

structure Input where
  version : String
  deriving DecidableEq, Repr

structure Output where
  installed : Bool
  versionInstalled : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.version ≠ ""
  post := fun i o => o.installed = true ∧
                     (o.versionInstalled = i.version ↔ i.version = "1.0") ∧
                     (o.versionInstalled = "2.48" ↔ i.version = "2.48")

example : Spec.pre { version := "a" } ∧ Spec.post { version := "a" } { installed := true, versionInstalled := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { installed := true,
    versionInstalled := if x.version = "1.0" then x.version else if x.version = "2.48" then "2.48" else x.version }
