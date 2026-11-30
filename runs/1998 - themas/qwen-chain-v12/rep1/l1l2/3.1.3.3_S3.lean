import ContractForge
open ContractForge

-- 3.1.3.3/S3: A current temperature value that is received from an individual thermostat shall be compared to the valid temperature range values.

-- L0 spec

structure Input where
  temperature : Nat
  valid_min   : Nat
  valid_max   : Nat
  deriving DecidableEq, Repr

structure Output where
  valid   : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.temperature ≠ 0 ∧ i.valid_min ≠ 0 ∧ i.valid_max ≠ 0
  post := fun i o => (o.valid = true ↔ i.temperature ≥ i.valid_min ∧ i.temperature ≤ i.valid_max) ∧
                     (o.valid = false → o.message = "Temperature out of range")

example : Spec.pre { temperature := 25, valid_min := 10, valid_max := 30 } ∧
          Spec.post { temperature := 25, valid_min := 10, valid_max := 30 }
                    { valid := true, message := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  valid   : Bool
  message : String
  deriving DecidableEq, Repr

def CheckTemperatureContract : Contract Input Mid where
  pre  := fun i => i.temperature ≠ 0 ∧ i.valid_min ≠ 0 ∧ i.valid_max ≠ 0
  post := fun i m => m.valid = true ↔ i.temperature ≥ i.valid_min ∧ i.temperature ≤ i.valid_max

def FormatMessageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (m.valid = true → o.valid = true) ∧
                     (m.valid = false → o.valid = false ∧ o.message = "Temperature out of range")

theorem po1 : Contract.Compatible CheckTemperatureContract FormatMessageContract := by
  discharge_po1 [CheckTemperatureContract, FormatMessageContract, Spec]

theorem po2 : Contract.Refines (CheckTemperatureContract.seq FormatMessageContract) Spec := by
  discharge_po2 [CheckTemperatureContract, FormatMessageContract, Spec]

-- L2 CheckTemperatureContract (success=True)

def CheckTemperatureContractImpl (x : Input) : Mid :=
  { valid := decide (x.temperature ≥ x.valid_min ∧ x.temperature ≤ x.valid_max),
    message := "" }

theorem CheckTemperatureContractImpl_ok : CheckTemperatureContract.Satisfies CheckTemperatureContractImpl := by
  discharge_po3 [CheckTemperatureContract, CheckTemperatureContractImpl]

-- L2 FormatMessageContract (success=True)

def FormatMessageContractImpl (x : Mid) : Output :=
  { valid := if x.valid = true then true else if x.valid = false then false else false,
    message := if x.valid = false then "Temperature out of range" else "" }

theorem FormatMessageContractImpl_ok : FormatMessageContract.Satisfies FormatMessageContractImpl := by
  discharge_po3 [FormatMessageContract, FormatMessageContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (FormatMessageContractImpl ∘ CheckTemperatureContractImpl) :=
  Contract.system_sound po1 po2 CheckTemperatureContractImpl_ok FormatMessageContractImpl_ok
