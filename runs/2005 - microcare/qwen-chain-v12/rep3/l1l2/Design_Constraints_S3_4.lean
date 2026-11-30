import ContractForge
open ContractForge

-- Design Constraints/S3#4: The system should generate message with two option "Continue - Yes/No" while the user trying to create a new VSP with an existing name, If the user press Yes the system will allow the user to enter the same, if not the system wont allow the new entry to save.

-- L0 spec

structure Input where
  name : String
  existingNames : List String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  message  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.name ≠ ""
  post := fun i o =>
    (o.message = "Continue - Yes/No" ↔ i.name ∈ i.existingNames) ∧
    (o.accepted = true ↔
      (o.message = "Continue - Yes/No" ∧ o.message.toList.any (· == 'Y')) ∨
      (o.message = "" ∧ i.name ∉ i.existingNames))

example : Spec.pre { name := "VSP1", existingNames := ["VSP1", "VSP2"] } ∧ Spec.post { name := "VSP1", existingNames := ["VSP1", "VSP2"] } { accepted := true, message := "Continue - Yes/No" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  message : String
  name : String
  existingNames : List String
  deriving DecidableEq, Repr

def ComputeMessageContract : Contract Input Mid where
  pre  := fun i => i.name ≠ ""
  post := fun i m => (m.message = "Continue - Yes/No" ↔ i.name ∈ i.existingNames) ∧ m.name = i.name ∧ m.existingNames = i.existingNames

def DecideAcceptanceContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.message = m.message ∧
                     (o.accepted = true ↔
                       (m.message = "Continue - Yes/No" ∧ m.message.toList.any (· == 'Y')) ∨
                       (m.message = "" ∧ m.name ∉ m.existingNames))



theorem po1 : Contract.Compatible ComputeMessageContract DecideAcceptanceContract := by
  discharge_po1 [ComputeMessageContract, DecideAcceptanceContract, Spec]

theorem po2 : Contract.Refines (ComputeMessageContract.seq DecideAcceptanceContract) Spec := by
  discharge_po2 [ComputeMessageContract, DecideAcceptanceContract, Spec]

-- L2 ComputeMessageContract (success=True)

def ComputeMessageContractImpl (x : Input) : Mid :=
  { message := if x.name ∈ x.existingNames then "Continue - Yes/No" else "Not Found",
    name := x.name,
    existingNames := x.existingNames }

theorem ComputeMessageContractImpl_ok : ComputeMessageContract.Satisfies ComputeMessageContractImpl := by
  discharge_po3 [ComputeMessageContract, ComputeMessageContractImpl]

-- L2 DecideAcceptanceContract (success=True)

def DecideAcceptanceContractImpl (x : Mid) : Output :=
  { accepted := decide ((x.message = "Continue - Yes/No" ∧ x.message.toList.any (· == 'Y')) ∨
                       (x.message = "" ∧ x.name ∉ x.existingNames)),
    message := x.message }

theorem DecideAcceptanceContractImpl_ok : DecideAcceptanceContract.Satisfies DecideAcceptanceContractImpl := by
  discharge_po3 [DecideAcceptanceContract, DecideAcceptanceContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (DecideAcceptanceContractImpl ∘ ComputeMessageContractImpl) :=
  Contract.system_sound po1 po2 ComputeMessageContractImpl_ok DecideAcceptanceContractImpl_ok
