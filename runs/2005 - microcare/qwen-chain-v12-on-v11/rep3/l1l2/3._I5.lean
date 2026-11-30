import ContractForge
open ContractForge

-- 3./I5: The VSP will send the collected claim forms monthly and send it to MSIU field office.

-- L0 spec

structure ClaimForm where
  formNumber : Nat
  date       : String
  deriving DecidableEq, Repr

structure Input where
  forms : List ClaimForm
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  message  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.forms.Nodup
  post := fun i o => (o.accepted = true ↔ i.forms.length > 0) ∧
                     (o.accepted = false → o.message = "No claim forms to process.")

example : Spec.pre { forms := [{ formNumber := 1, date := "2023-10-01" }] } ∧
          Spec.post { forms := [{ formNumber := 1, date := "2023-10-01" }] }
                    { accepted := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  formCount : Nat
  ok        : Bool
  deriving DecidableEq, Repr

def CountFormsContract : Contract Input Mid where
  pre  := fun i => i.forms.Nodup
  post := fun i m => m.formCount = i.forms.length ∧ m.ok = (i.forms.length > 0)

def ProcessClaimsContract : Contract Mid Output where
  pre  := fun m => True
  post := fun m o => (o.accepted = true ↔ m.formCount > 0) ∧
                     (o.accepted = false → o.message = "No claim forms to process.")



theorem po1 : Contract.Compatible CountFormsContract ProcessClaimsContract := by
  discharge_po1 [CountFormsContract, ProcessClaimsContract, Spec]

theorem po2 : Contract.Refines (CountFormsContract.seq ProcessClaimsContract) Spec := by
  discharge_po2 [CountFormsContract, ProcessClaimsContract, Spec]

-- L2 CountFormsContract (success=True)

def CountFormsContractImpl (x : Input) : Mid :=
  { formCount := x.forms.length,
    ok := x.forms.length > 0 }

theorem CountFormsContractImpl_ok : CountFormsContract.Satisfies CountFormsContractImpl := by
  discharge_po3 [CountFormsContract, CountFormsContractImpl]

-- L2 ProcessClaimsContract (success=True)

def ProcessClaimsContractImpl (x : Mid) : Output :=
  { accepted := decide (x.formCount > 0),
    message := if x.formCount = 0 then "No claim forms to process." else "" }

theorem ProcessClaimsContractImpl_ok : ProcessClaimsContract.Satisfies ProcessClaimsContractImpl := by
  discharge_po3 [ProcessClaimsContract, ProcessClaimsContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (ProcessClaimsContractImpl ∘ CountFormsContractImpl) :=
  Contract.system_sound po1 po2 CountFormsContractImpl_ok ProcessClaimsContractImpl_ok
