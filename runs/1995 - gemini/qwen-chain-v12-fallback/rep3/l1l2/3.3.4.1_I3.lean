import ContractForge
open ContractForge

-- 3.3.4.1/I3: Exchange of control information, in the form of commands and status information. (Bi-directional traffic) (see also Section 3.1.1 on page 3- 1). •Collection and transfer (for archiving or remote access) of raw astronomical

-- L0 spec

structure Input where
  command : String
  status  : String
  deriving DecidableEq, Repr

structure Output where
  commandResponse : String
  statusResponse  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.command ≠ "" ∧ i.status ≠ ""
  post := fun i o => (o.commandResponse = i.command ∧ o.statusResponse = i.status) ∨
                     (o.commandResponse = i.status ∧ o.statusResponse = i.command) ∧
                     (o.commandResponse ≠ i.command ∨ o.statusResponse ≠ i.status)

example : Spec.pre { command := "start", status := "ready" } ∧
          Spec.post { command := "start", status := "ready" }
                    { commandResponse := "start", statusResponse := "ready" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  commandResponse : String
  statusResponse  : String
  command : String
  status : String
  isStart : Bool
  deriving DecidableEq, Repr

def ComputeResponsesContract : Contract Input Mid where
  pre  := fun i => i.command ≠ "" ∧ i.status ≠ ""
  post := fun i m => (m.commandResponse = i.command ∧ m.statusResponse = i.status) ∨
                     (m.commandResponse = i.status ∧ m.statusResponse = i.command) ∧
                     m.isStart = (i.command = "start" ∧ i.status = "ready")

def ApplyResponsesContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.commandResponse = m.commandResponse ∧ o.statusResponse = m.statusResponse) ∨
                     (o.commandResponse = m.statusResponse ∧ o.statusResponse = m.commandResponse) ∧
                     (o.commandResponse ≠ m.commandResponse ∨ o.statusResponse ≠ m.statusResponse)

theorem po1 : Contract.Compatible ComputeResponsesContract ApplyResponsesContract := by
  discharge_po1 [ComputeResponsesContract, ApplyResponsesContract, Spec]

theorem po2 : Contract.Refines (ComputeResponsesContract.seq ApplyResponsesContract) Spec := by
  discharge_po2 [ComputeResponsesContract, ApplyResponsesContract, Spec]

-- L2 ComputeResponsesContract (success=True)

def ComputeResponsesContractImpl (x : Input) : Mid :=
  { commandResponse := if x.command = "start" ∧ x.status = "ready" then x.command else x.status,
    statusResponse := if x.command = "start" ∧ x.status = "ready" then x.status else x.command,
    command := x.command,
    status := x.status,
    isStart := x.command = "start" ∧ x.status = "ready" }

theorem ComputeResponsesContractImpl_ok : ComputeResponsesContract.Satisfies ComputeResponsesContractImpl := by
  discharge_po3 [ComputeResponsesContract, ComputeResponsesContractImpl]

-- L2 ApplyResponsesContract (success=True)

def ApplyResponsesContractImpl (x : Mid) : Output :=
  { commandResponse := x.commandResponse, statusResponse := x.statusResponse }

theorem ApplyResponsesContractImpl_ok : ApplyResponsesContract.Satisfies ApplyResponsesContractImpl := by
  discharge_po3 [ApplyResponsesContract, ApplyResponsesContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (ApplyResponsesContractImpl ∘ ComputeResponsesContractImpl) :=
  Contract.system_sound po1 po2 ComputeResponsesContractImpl_ok ApplyResponsesContractImpl_ok
