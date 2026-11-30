import ContractForge
open ContractForge

-- 5.6.3/S1: A means of directed network selection should be provided to ensure that the MS registers with the required network.

-- L0 spec

structure Input where
  networkSelection : String
  network          : String
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  network    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.networkSelection ≠ ""
  post := fun i o => (o.registered = true ↔ i.networkSelection = i.network) ∧
                     (o.registered = false → o.network = "")

example : Spec.pre { networkSelection := "10.0.0.1", network := "10.0.0.1" } ∧
          Spec.post { networkSelection := "10.0.0.1", network := "10.0.0.1" }
                    { registered := true, network := "10.0.0.1" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  networkSelection : String
  network          : String
  registrationResult : Bool
  deriving DecidableEq, Repr

def RegistrationContract : Contract Input Mid where
  pre  := fun i => i.networkSelection ≠ ""
  post := fun i m => m.networkSelection = i.networkSelection ∧ m.network = i.network ∧ m.registrationResult = (i.networkSelection = i.network)

def ApplyRegistrationContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.registered = true ↔ m.registrationResult) ∧
                     (o.registered = false → o.network = "")

theorem po1 : Contract.Compatible RegistrationContract ApplyRegistrationContract := by
  discharge_po1 [RegistrationContract, ApplyRegistrationContract, Spec]

theorem po2 : Contract.Refines (RegistrationContract.seq ApplyRegistrationContract) Spec := by
  discharge_po2 [RegistrationContract, ApplyRegistrationContract, Spec]

-- L2 RegistrationContract (success=True)

def RegistrationContractImpl (x : Input) : Mid :=
  { networkSelection := x.networkSelection,
    network := x.network,
    registrationResult := x.networkSelection = x.network }

theorem RegistrationContractImpl_ok : RegistrationContract.Satisfies RegistrationContractImpl := by
  discharge_po3 [RegistrationContract, RegistrationContractImpl]

-- L2 ApplyRegistrationContract (success=True)

def ApplyRegistrationContractImpl (x : Mid) : Output :=
  { registered := decide (x.registrationResult),
    network := if x.registrationResult then x.network else "" }

theorem ApplyRegistrationContractImpl_ok : ApplyRegistrationContract.Satisfies ApplyRegistrationContractImpl := by
  discharge_po3 [ApplyRegistrationContract, ApplyRegistrationContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (ApplyRegistrationContractImpl ∘ RegistrationContractImpl) :=
  Contract.system_sound po1 po2 RegistrationContractImpl_ok ApplyRegistrationContractImpl_ok
