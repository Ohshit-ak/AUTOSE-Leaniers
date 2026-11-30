import ContractForge
open ContractForge

-- 3.1.3/R1: REQ-1: KeePass must be downloaded and installed

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { installationSuccessful := decide ((x.downloadUrl = "https://keepass.info/download.php" ∧
     x.installationPath ≠ "")) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
