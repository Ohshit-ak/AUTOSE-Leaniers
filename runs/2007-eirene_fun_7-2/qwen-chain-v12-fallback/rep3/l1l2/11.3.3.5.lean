import ContractForge
open ContractForge

-- 11.3.3.5: 11.3.3.5 An EIRENE mobile shall remove the displayed functional number and provide an indication to the user that deregistration has taken place. (M)

-- L0 spec

structure FunctionalNumber where
  number : String
  deriving DecidableEq, Repr

structure Input where
  functionalNumber : FunctionalNumber
  display         : String
  indication      : String
  deriving DecidableEq, Repr

structure Output where
  display         : String
  indication      : String
  deregistered   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.display ≠ "" ∧ i.indication ≠ ""
  post := fun i o => (o.deregistered = true ↔ i.functionalNumber.number = i.display) ∧
                     (o.deregistered = true → o.display = "" ∧ o.indication = "Deregistration complete")

example : Spec.pre { functionalNumber := { number := "12345" }, display := "12345", indication := "Deregister" } ∧
          Spec.post { functionalNumber := { number := "12345" }, display := "12345", indication := "Deregister" }
                    { display := "", indication := "Deregistration complete", deregistered := true } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  deregistered : Bool
  deriving DecidableEq, Repr

def ComputeDeregistrationContract : Contract Input Mid where
  pre  := fun i => i.display ≠ "" ∧ i.indication ≠ ""
  post := fun i m => m.deregistered = true ↔ i.functionalNumber.number = i.display

def ApplyDeregistrationContract : Contract Mid Output where
  pre  := fun m => True
  post := fun m o => o.deregistered = m.deregistered ∧
                     (o.deregistered = true → o.display = "" ∧ o.indication = "Deregistration complete")



theorem po1 : Contract.Compatible ComputeDeregistrationContract ApplyDeregistrationContract := by
  discharge_po1 [ComputeDeregistrationContract, ApplyDeregistrationContract, Spec]

theorem po2 : Contract.Refines (ComputeDeregistrationContract.seq ApplyDeregistrationContract) Spec := by
  discharge_po2 [ComputeDeregistrationContract, ApplyDeregistrationContract, Spec]

-- L2 ComputeDeregistrationContract (success=True)

def ComputeDeregistrationContractImpl (x : Input) : Mid :=
  { deregistered := decide (x.functionalNumber.number = x.display) }

theorem ComputeDeregistrationContractImpl_ok : ComputeDeregistrationContract.Satisfies ComputeDeregistrationContractImpl := by
  discharge_po3 [ComputeDeregistrationContract, ComputeDeregistrationContractImpl]

-- L2 ApplyDeregistrationContract (success=True)

def ApplyDeregistrationContractImpl (x : Mid) : Output :=
  { display := if x.deregistered then "" else "Deregistration pending",
    indication := if x.deregistered then "Deregistration complete" else "Deregistration pending",
    deregistered := x.deregistered }

theorem ApplyDeregistrationContractImpl_ok : ApplyDeregistrationContract.Satisfies ApplyDeregistrationContractImpl := by
  discharge_po3 [ApplyDeregistrationContract, ApplyDeregistrationContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (ApplyDeregistrationContractImpl ∘ ComputeDeregistrationContractImpl) :=
  Contract.system_sound po1 po2 ComputeDeregistrationContractImpl_ok ApplyDeregistrationContractImpl_ok
