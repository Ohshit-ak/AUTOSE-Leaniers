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
  patchVersion    : String
  success         : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.webStoreVersion ≠ ""
  post := fun i o => (o.success = true ↔
    ∃ p ∈ i.patches, p.version > i.webStoreVersion) ∧
    (o.webStoreVersion = i.webStoreVersion ∧
     o.patchVersion = (if o.success then
                         (i.patches.filter (fun p => p.version > i.webStoreVersion).head.getD "")
                       else
                         i.webStoreVersion) ∧
     o.success = true → o.webStoreVersion ≠ i.webStoreVersion)

example : Spec.pre { webStoreVersion := "1.2.3", patches := [{ version := "1.2.4" }, { version := "1.3.0" }] } ∧
          Spec.post { webStoreVersion := "1.2.3", patches := [{ version := "1.2.4" }, { version := "1.3.0" }] }
                    { webStoreVersion := "1.3.0", patchVersion := "1.3.0", success := true } := by
  unfold Spec; decide
