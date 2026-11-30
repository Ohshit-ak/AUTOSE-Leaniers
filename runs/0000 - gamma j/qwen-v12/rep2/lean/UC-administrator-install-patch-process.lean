import ContractForge
open ContractForge

-- UC-administrator-install-patch-process: Install patch process: Install patches or software updates to the web store.
-- compiles: False · rejects_bad_example: None · checked: False

structure Patch where
  version : String
  deriving DecidableEq, Repr

structure Input where
  webStoreVersion : String
  patches         : List Patch
  deriving DecidableEq, Repr

structure Output where
  webStoreVersion : String
  patchInstalled  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.webStoreVersion ≠ ""
  post := fun i o => (o.patchInstalled = true ↔
    ∃ p ∈ i.patches, p.version = i.webStoreVersion) ∧
    o.webStoreVersion = i.webStoreVersion

example : Spec.pre { webStoreVersion := "1.0.0", patches := [{ version := "1.0.1" }] } ∧
          Spec.post { webStoreVersion := "1.0.0", patches := [{ version := "1.0.1" }] }
                    { patchInstalled := true, webStoreVersion := "1.0.1" } := by
  unfold Spec; decide
