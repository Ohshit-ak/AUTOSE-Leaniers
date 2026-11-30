import ContractForge
open ContractForge

-- 3.1.3/R1: REQ-1: KeePass must be downloaded and installed

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { installed := x.downloadUrl = "https://keepass.info/download.php", installationPath := "C:\\Program Files\\KeePass" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
