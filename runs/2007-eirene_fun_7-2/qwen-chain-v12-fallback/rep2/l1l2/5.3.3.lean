import ContractForge
open ContractForge

-- 5.3.3: 5.3.3 Measures should be taken to reduce the risk of theft of radio equipment. Examples of such measures include physical protection, alarms and access control measures. (I)

-- L0 spec

structure Input where
  radioEquipment : Nat
  alarms         : Nat
  accessControls : Nat
  deriving DecidableEq, Repr

structure Output where
  radioEquipment : Nat
  alarms         : Nat
  accessControls : Nat
  securityLevel  : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.radioEquipment
  post := fun i o => (o.securityLevel = i.radioEquipment + i.alarms + i.accessControls) ∧
                     (o.securityLevel ≥ 5 → o.alarms > 0 ∧ o.accessControls > 0)

example : Spec.pre { radioEquipment := 5, alarms := 2, accessControls := 3 } ∧
          Spec.post { radioEquipment := 5, alarms := 2, accessControls := 3 }
                    { radioEquipment := 5, alarms := 2, accessControls := 3, securityLevel := 10 } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  securityLevel : Nat
  deriving DecidableEq, Repr

def ComputeSecurityLevelContract : Contract Input Mid where
  pre  := fun i => 0 < i.radioEquipment
  post := fun i m => m.securityLevel = i.radioEquipment + i.alarms + i.accessControls

def ApplySecurityLevelContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.securityLevel = m.securityLevel) ∧
                     (o.securityLevel ≥ 5 → o.alarms > 0 ∧ o.accessControls > 0)

theorem po1 : Contract.Compatible ComputeSecurityLevelContract ApplySecurityLevelContract := by
  discharge_po1 [ComputeSecurityLevelContract, ApplySecurityLevelContract, Spec]

theorem po2 : Contract.Refines (ComputeSecurityLevelContract.seq ApplySecurityLevelContract) Spec := by
  discharge_po2 [ComputeSecurityLevelContract, ApplySecurityLevelContract, Spec]

-- L2 ComputeSecurityLevelContract (success=True)

def ComputeSecurityLevelContractImpl (x : Input) : Mid :=
  { securityLevel := x.radioEquipment + x.alarms + x.accessControls }

theorem ComputeSecurityLevelContractImpl_ok : ComputeSecurityLevelContract.Satisfies ComputeSecurityLevelContractImpl := by
  discharge_po3 [ComputeSecurityLevelContract, ComputeSecurityLevelContractImpl]

-- L2 ApplySecurityLevelContract (success=True)

def ApplySecurityLevelContractImpl (x : Mid) : Output :=
  { radioEquipment := 0,
    alarms := if x.securityLevel ≥ 5 then 1 else 0,
    accessControls := if x.securityLevel ≥ 5 then 1 else 0,
    securityLevel := x.securityLevel }

theorem ApplySecurityLevelContractImpl_ok : ApplySecurityLevelContract.Satisfies ApplySecurityLevelContractImpl := by
  discharge_po3 [ApplySecurityLevelContract, ApplySecurityLevelContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (ApplySecurityLevelContractImpl ∘ ComputeSecurityLevelContractImpl) :=
  Contract.system_sound po1 po2 ComputeSecurityLevelContractImpl_ok ApplySecurityLevelContractImpl_ok
