import ContractForge
open ContractForge

-- 3.1.3/R1: REQ-1: KeePass must be downloaded and installed
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  downloadUrl : String
  installationPath : String
  deriving DecidableEq, Repr

structure Output where
  installationSuccessful : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.downloadUrl ≠ "" ∧ i.installationPath ≠ ""
  post := fun i o => o.installationSuccessful = true ↔
    (i.downloadUrl = "https://keepass.info/download.php" ∧
     i.installationPath ≠ "")

example : Spec.pre { downloadUrl := "https://keepass.info/download.php",
                     installationPath := "/opt/keepass" } ∧
          Spec.post { downloadUrl := "https://keepass.info/download.php",
                      installationPath := "/opt/keepass" }
                    { installationSuccessful := true } := by
  unfold Spec; decide
