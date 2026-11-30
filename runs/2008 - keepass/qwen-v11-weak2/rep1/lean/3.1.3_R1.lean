import ContractForge
open ContractForge

-- 3.1.3/R1: REQ-1: KeePass must be downloaded and installed
-- compiles: True · rejects_bad_example: True · checked: True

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
                     (o.versionInstalled = i.version ↔ i.version = "2.48") ∧
                     (o.versionInstalled ≠ i.version → o.versionInstalled = "2.48")

example : Spec.pre { version := "2.48" } ∧
          Spec.post { version := "2.48" }
                    { installed := true, versionInstalled := "2.48" } := by
  unfold Spec; decide
