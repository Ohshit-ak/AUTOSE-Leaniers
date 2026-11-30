import ContractForge
open ContractForge

-- 5.5.24/S1: Calls shall be able to be terminated by either party subject to the requirements shown in tables 5A-2 and 5A-3.

-- L0 spec

structure Call where
  duration : Nat
  status   : String
  deriving DecidableEq, Repr

structure Input where
  duration : Nat
  status   : String
  terminatingParty : String
  deriving DecidableEq, Repr

structure Output where
  duration : Nat
  status   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.status ∈ ["active", "initiated"] ∧
                   (i.terminatingParty = "driver" ∨ i.terminatingParty = "passenger")
  post := fun i o => (o.duration = i.duration ∧
                      (o.status = "terminated" ↔ i.status = "active" ∧
                       (i.terminatingParty = "driver" ∨ i.terminatingParty = "passenger"))) ∧
                    (o.status = "active" → o.duration = i.duration + 1)

example : Spec.pre { duration := 5, status := "active", terminatingParty := "driver" } ∧ Spec.post { duration := 5, status := "active", terminatingParty := "driver" } { duration := 5, status := "terminated" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  duration : Nat
  status : String
  isTerminated : Bool
  deriving DecidableEq, Repr

def ComputeDurationContract : Contract Input Mid where
  pre  := fun i => i.status ∈ ["active", "initiated"] ∧
                   (i.terminatingParty = "driver" ∨ i.terminatingParty = "passenger")
  post := fun i m => (m.duration = i.duration ∧
                      (m.status = "terminated" ↔ i.status = "active" ∧
                       (i.terminatingParty = "driver" ∨ i.terminatingParty = "passenger"))) ∧
                    m.isTerminated = (i.status = "active" ∧
                                      (i.terminatingParty = "driver" ∨ i.terminatingParty = "passenger"))

def FinalizeStatusContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.duration = m.duration ∧
                      (o.status = "terminated" ↔ m.status = "terminated")) ∧
                    (o.status = "active" → o.duration = m.duration + 1)

theorem po1 : Contract.Compatible ComputeDurationContract FinalizeStatusContract := by
  discharge_po1 [ComputeDurationContract, FinalizeStatusContract, Spec]

theorem po2 : Contract.Refines (ComputeDurationContract.seq FinalizeStatusContract) Spec := by
  discharge_po2 [ComputeDurationContract, FinalizeStatusContract, Spec]

-- L2 ComputeDurationContract (success=True)

def ComputeDurationContractImpl (x : Input) : Mid :=
  { duration := x.duration,
    status := if x.status = "active" ∧
                       (x.terminatingParty = "driver" ∨ x.terminatingParty = "passenger") then "terminated" else "active",
    isTerminated := x.status = "active" ∧
                                      (x.terminatingParty = "driver" ∨ x.terminatingParty = "passenger") }

theorem ComputeDurationContractImpl_ok : ComputeDurationContract.Satisfies ComputeDurationContractImpl := by
  discharge_po3 [ComputeDurationContract, ComputeDurationContractImpl]

-- L2 FinalizeStatusContract (success=True)

def FinalizeStatusContractImpl (x : Mid) : Output :=
  { duration := x.duration,
    status := if x.status = "terminated" then "terminated" else "" }

theorem FinalizeStatusContractImpl_ok : FinalizeStatusContract.Satisfies FinalizeStatusContractImpl := by
  discharge_po3 [FinalizeStatusContract, FinalizeStatusContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (FinalizeStatusContractImpl ∘ ComputeDurationContractImpl) :=
  Contract.system_sound po1 po2 ComputeDurationContractImpl_ok FinalizeStatusContractImpl_ok
