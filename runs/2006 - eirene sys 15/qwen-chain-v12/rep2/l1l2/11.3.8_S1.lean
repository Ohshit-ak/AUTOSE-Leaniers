import ContractForge
open ContractForge

-- 11.3.8/S1: The network operator shall implement the required functionality to validate the information exchanged between the mobile and network on registration and deregistration.

-- L0 spec

structure Input where
  mobileNumber : String
  networkNumber : String
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mobileNumber ≠ "" ∧ i.networkNumber ≠ ""
  post := fun i o => (o.valid = true ↔ i.mobileNumber = i.networkNumber) ∧
                     (o.valid = false → o.message = "Numbers do not match")

example : Spec.pre { mobileNumber := "1234567890", networkNumber := "1234567890" } ∧
          Spec.post { mobileNumber := "1234567890", networkNumber := "1234567890" }
                    { valid := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  valid : Bool
  deriving DecidableEq, Repr

def ValidateNumbersContract : Contract Input Mid where
  pre  := fun i => i.mobileNumber ≠ "" ∧ i.networkNumber ≠ ""
  post := fun i m => m.valid = (i.mobileNumber = i.networkNumber)

def FormatMessageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (m.valid = true → o.valid = true) ∧
                     (m.valid = false → o.valid = false ∧ o.message = "Numbers do not match")

theorem po1 : Contract.Compatible ValidateNumbersContract FormatMessageContract := by
  discharge_po1 [ValidateNumbersContract, FormatMessageContract, Spec]

theorem po2 : Contract.Refines (ValidateNumbersContract.seq FormatMessageContract) Spec := by
  discharge_po2 [ValidateNumbersContract, FormatMessageContract, Spec]

-- L2 ValidateNumbersContract (success=True)

def ValidateNumbersContractImpl (x : Input) : Mid :=
  { valid := x.mobileNumber = x.networkNumber }

theorem ValidateNumbersContractImpl_ok : ValidateNumbersContract.Satisfies ValidateNumbersContractImpl := by
  discharge_po3 [ValidateNumbersContract, ValidateNumbersContractImpl]

-- L2 FormatMessageContract (success=True)

def FormatMessageContractImpl (x : Mid) : Output :=
  { valid := if x.valid = true then true else if x.valid = false then false else false,
    message := if x.valid = false then "Numbers do not match" else "" }

theorem FormatMessageContractImpl_ok : FormatMessageContract.Satisfies FormatMessageContractImpl := by
  discharge_po3 [FormatMessageContract, FormatMessageContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (FormatMessageContractImpl ∘ ValidateNumbersContractImpl) :=
  Contract.system_sound po1 po2 ValidateNumbersContractImpl_ok FormatMessageContractImpl_ok
