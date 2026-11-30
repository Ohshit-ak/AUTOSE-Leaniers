import ContractForge
open ContractForge

-- 5.2.2v: 5.2.2v The use of Push-To-Talk for all types of communications is acceptable if needed for ergonomic reasons or to avoid the noise of the cab being transmitted to the other party. (I)

-- L0 spec

structure Call where
  type : String
  deriving DecidableEq, Repr

structure Input where
  pushToTalk : Bool
  callType   : String
  deriving DecidableEq, Repr

structure Output where
  accepted   : Bool
  message    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.pushToTalk = true
  post := fun i o => (o.accepted = true ↔ i.callType = "ergonomic" ∨ i.callType = "noise_reduction") ∧
                     (o.message = "Call accepted for ergonomic or noise reduction reasons." ↔ o.accepted = true) ∧
                     (o.message = "Call not accepted." ↔ o.accepted = false)

example : Spec.pre { pushToTalk := true, callType := "ergonomic" } ∧
          Spec.post { pushToTalk := true, callType := "ergonomic" }
                    { accepted := true, message := "Call accepted for ergonomic or noise reduction reasons." } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  accepted   : Bool
  message    : String
  deriving DecidableEq, Repr

def ComputeAcceptanceContract : Contract Input Mid where
  pre  := fun i => i.pushToTalk = true
  post := fun i m => m.accepted = true ↔ i.callType = "ergonomic" ∨ i.callType = "noise_reduction"

def FormatMessageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.accepted = m.accepted ∧
                     (o.message = "Call accepted for ergonomic or noise reduction reasons." ↔ o.accepted = true) ∧
                     (o.message = "Call not accepted." ↔ o.accepted = false)

theorem po1 : Contract.Compatible ComputeAcceptanceContract FormatMessageContract := by
  discharge_po1 [ComputeAcceptanceContract, FormatMessageContract, Spec]

theorem po2 : Contract.Refines (ComputeAcceptanceContract.seq FormatMessageContract) Spec := by
  discharge_po2 [ComputeAcceptanceContract, FormatMessageContract, Spec]

-- L2 ComputeAcceptanceContract (success=True)

def ComputeAcceptanceContractImpl (x : Input) : Mid :=
  { accepted := decide (x.callType = "ergonomic" ∨ x.callType = "noise_reduction"),
    message := "" }

theorem ComputeAcceptanceContractImpl_ok : ComputeAcceptanceContract.Satisfies ComputeAcceptanceContractImpl := by
  discharge_po3 [ComputeAcceptanceContract, ComputeAcceptanceContractImpl]

-- L2 FormatMessageContract (success=True)

def FormatMessageContractImpl (x : Mid) : Output :=
  { accepted := x.accepted,
    message := if x.accepted then "Call accepted for ergonomic or noise reduction reasons." else "Call not accepted." }

theorem FormatMessageContractImpl_ok : FormatMessageContract.Satisfies FormatMessageContractImpl := by
  discharge_po3 [FormatMessageContract, FormatMessageContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (FormatMessageContractImpl ∘ ComputeAcceptanceContractImpl) :=
  Contract.system_sound po1 po2 ComputeAcceptanceContractImpl_ok FormatMessageContractImpl_ok
