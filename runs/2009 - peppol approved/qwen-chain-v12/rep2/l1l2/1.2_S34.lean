import ContractForge
open ContractForge

-- 1.2/S34: Currently a new version of the Austrian Federal Procurement Act is elaborated which will probably change the necessity for the Economic Operator to just give a declaration on oath concerning the Economic Operator's suitability.

-- L0 spec

structure Input where
  declaration : String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  message  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.declaration ≠ ""
  post := fun i o => (o.accepted = true ↔ i.declaration = "I declare that I am suitable for this tender.") ∧
                     (o.accepted = false → o.message = "The declaration does not match the required format.")

example : Spec.pre { declaration := "I declare that I am suitable for this tender." } ∧
          Spec.post { declaration := "I declare that I am suitable for this tender." }
                    { accepted := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  accepted : Bool
  message  : String
  deriving DecidableEq, Repr

def CheckDeclarationContract : Contract Input Mid where
  pre  := fun i => i.declaration ≠ ""
  post := fun i m => m.accepted = true ↔ i.declaration = "I declare that I am suitable for this tender."

def FormatMessageContract : Contract Mid Output where
  pre  := fun m => True
  post := fun m o => o.accepted = m.accepted
                     ∧ o.message = if m.accepted then "" else "The declaration does not match the required format."



theorem po1 : Contract.Compatible CheckDeclarationContract FormatMessageContract := by
  discharge_po1 [CheckDeclarationContract, FormatMessageContract, Spec]

theorem po2 : Contract.Refines (CheckDeclarationContract.seq FormatMessageContract) Spec := by
  discharge_po2 [CheckDeclarationContract, FormatMessageContract, Spec]

-- L2 CheckDeclarationContract (success=True)

def CheckDeclarationContractImpl (x : Input) : Mid :=
  { accepted := decide (x.declaration = "I declare that I am suitable for this tender."),
    message := "" }

theorem CheckDeclarationContractImpl_ok : CheckDeclarationContract.Satisfies CheckDeclarationContractImpl := by
  discharge_po3 [CheckDeclarationContract, CheckDeclarationContractImpl]

-- L2 FormatMessageContract (success=True)

def FormatMessageContractImpl (x : Mid) : Output :=
  { accepted := x.accepted,
    message := if x.accepted then "" else "The declaration does not match the required format." }

theorem FormatMessageContractImpl_ok : FormatMessageContract.Satisfies FormatMessageContractImpl := by
  discharge_po3 [FormatMessageContract, FormatMessageContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (FormatMessageContractImpl ∘ CheckDeclarationContractImpl) :=
  Contract.system_sound po1 po2 CheckDeclarationContractImpl_ok FormatMessageContractImpl_ok
