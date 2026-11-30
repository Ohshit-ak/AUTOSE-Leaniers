import ContractForge
open ContractForge

-- 3.1.3/R1: REQ-1: KeePass must be downloaded and installed
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  downloadUrl : String
  deriving DecidableEq, Repr

structure Output where
  installed : Bool
  installationPath : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.downloadUrl ≠ ""
  post := fun i o => (o.installed = true ↔
    (i.downloadUrl = "https://keepass.info/download.php" ∧
     o.installationPath ≠ ""))

example : Spec.pre { downloadUrl := "https://keepass.info/download.php" } ∧
          Spec.post { downloadUrl := "https://keepass.info/download.php" }
                    { installed := true, installationPath := "C:\\Program Files\\KeePass" } := by
  unfold Spec; decide
