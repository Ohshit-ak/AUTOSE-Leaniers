import ContractForge
open ContractForge

-- Design Constraints/S3#4: The system should generate message with two option "Continue - Yes/No" while the user trying to create a new VSP with an existing name, If the user press Yes the system will allow the user to enter the same, if not the system wont allow the new entry to save.

-- L0 spec

structure Input where
  vspName : String
  existingVSPs : List String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  message  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vspName ≠ ""
  post := fun i o => (o.accepted = true ↔
    i.existingVSPs.contains i.vspName) ∧
    (o.message = "Continue - Yes" ↔ o.accepted = true) ∧
    (o.message = "Continue - No" ↔ o.accepted = false)

example : Spec.pre { vspName := "exampleVSP", existingVSPs := ["testVSP"] } ∧
          Spec.post { vspName := "exampleVSP", existingVSPs := ["testVSP"] }
                    { accepted := false, message := "Continue - No" } := by
  unfold Spec; decide

example : Spec.pre { vspName := "exampleVSP", existingVSPs := ["exampleVSP"] } ∧
          Spec.post { vspName := "exampleVSP", existingVSPs := ["exampleVSP"] }
                    { accepted := true, message := "Continue - Yes" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  accepted : Bool
  deriving DecidableEq, Repr

def CheckVSPContract : Contract Input Mid where
  pre  := fun i => i.vspName ≠ ""
  post := fun i m => m.accepted = (i.existingVSPs.contains i.vspName)

def FormatMessageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.accepted = m.accepted ∧
                     (o.message = "Continue - Yes" ↔ o.accepted = true) ∧
                     (o.message = "Continue - No" ↔ o.accepted = false)

theorem po1 : Contract.Compatible CheckVSPContract FormatMessageContract := by
  discharge_po1 [CheckVSPContract, FormatMessageContract, Spec]

theorem po2 : Contract.Refines (CheckVSPContract.seq FormatMessageContract) Spec := by
  discharge_po2 [CheckVSPContract, FormatMessageContract, Spec]

-- L2 CheckVSPContract (success=True)

def CheckVSPContractImpl (x : Input) : Mid :=
  { accepted := x.existingVSPs.contains x.vspName }

theorem CheckVSPContractImpl_ok : CheckVSPContract.Satisfies CheckVSPContractImpl := by
  discharge_po3 [CheckVSPContract, CheckVSPContractImpl]

-- L2 FormatMessageContract (success=True)

def FormatMessageContractImpl (x : Mid) : Output :=
  { accepted := x.accepted,
    message := if x.accepted then "Continue - Yes" else "Continue - No" }

theorem FormatMessageContractImpl_ok : FormatMessageContract.Satisfies FormatMessageContractImpl := by
  discharge_po3 [FormatMessageContract, FormatMessageContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (FormatMessageContractImpl ∘ CheckVSPContractImpl) :=
  Contract.system_sound po1 po2 CheckVSPContractImpl_ok FormatMessageContractImpl_ok
