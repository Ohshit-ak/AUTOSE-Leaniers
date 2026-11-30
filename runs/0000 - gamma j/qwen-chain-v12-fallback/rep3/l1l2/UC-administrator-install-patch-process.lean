import ContractForge
open ContractForge

-- UC-administrator-install-patch-process: Install patch process: Install patches or software updates to the web store.

-- L0 spec

structure Patch where
  name : String
  version : String
  deriving DecidableEq, Repr

structure Input where
  webStoreVersion : String
  patches : List Patch
  deriving DecidableEq, Repr

structure Output where
  webStoreVersion : String
  patchesInstalled : List Patch
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.webStoreVersion ≠ ""
  post := fun i o => o.webStoreVersion = i.webStoreVersion ∧
                     o.patchesInstalled.length = i.patches.length ∧
                     (∀ p ∈ o.patchesInstalled, p ∈ i.patches ∧ p.version = i.webStoreVersion)

example : Spec.pre { webStoreVersion := "1.2.3", patches := [{ name := "patch1", version := "1.2.3" }] } ∧
          Spec.post { webStoreVersion := "1.2.3", patches := [{ name := "patch1", version := "1.2.3" }] }
                    { webStoreVersion := "1.2.3", patchesInstalled := [{ name := "patch1", version := "1.2.3" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { webStoreVersion := x.webStoreVersion,
    patchesInstalled := x.patches.filter (fun p => p ∈ x.patches ∧ p.version = x.webStoreVersion) }
