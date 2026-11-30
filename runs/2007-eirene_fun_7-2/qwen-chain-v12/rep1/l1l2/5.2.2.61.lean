import ContractForge
open ContractForge

-- 5.2.2.61: 5.2.2.61 For group or broadcast calls, a means to leave the call without terminating the call shall be provided. (M) Receive text messages

-- L0 spec

structure CallMember where
  name : String
  deriving DecidableEq, Repr

structure Call where
  members : List CallMember
  deriving DecidableEq, Repr

structure Input where
  call : Call
  left : Bool
  deriving DecidableEq, Repr

structure Output where
  call : Call
  left : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.call.members.length > 0
  post := fun i o => (o.left = true ↔
    ∃ m ∈ i.call.members, m.name = "driver" ∧
    (∃ m ∈ i.call.members, m.name = "driver" → o.call = i.call)) ∧
    o.call.members.length = i.call.members.length ∧
    (o.left = false → o.call = i.call)

example : Spec.pre { call := { members := [{ name := "driver" }, { name := "passenger" }] },
                     left := true } ∧
          Spec.post { call := { members := [{ name := "driver" }, { name := "passenger" }] },
                      left := true } { call := { members := [{ name := "driver" }, { name := "passenger" }] },
                                         left := true } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  call : Call
  driverFound : Bool
  name : String
  deriving DecidableEq, Repr

def ComputeCallContract : Contract Input Mid where
  pre  := fun i => i.call.members.length > 0
  post := fun i m => m.call = i.call ∧ m.driverFound = (i.call.members.any fun m => m.name = "driver")

def ApplyLeftContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.left = true ↔ m.driverFound) ∧ o.call = m.call ∧
                     (o.left = false → o.call = m.call)

theorem po1 : Contract.Compatible ComputeCallContract ApplyLeftContract := by
  discharge_po1 [ComputeCallContract, ApplyLeftContract, Spec]

theorem po2 : Contract.Refines (ComputeCallContract.seq ApplyLeftContract) Spec := by
  discharge_po2 [ComputeCallContract, ApplyLeftContract, Spec]

-- L2 ComputeCallContract (success=True)

def ComputeCallContractImpl (x : Input) : Mid :=
  { call := x.call,
    driverFound := x.call.members.any fun m => m.name = "driver",
    name := "FILL" }

theorem ComputeCallContractImpl_ok : ComputeCallContract.Satisfies ComputeCallContractImpl := by
  discharge_po3 [ComputeCallContract, ComputeCallContractImpl]

-- L2 ApplyLeftContract (success=True)

def ApplyLeftContractImpl (x : Mid) : Output :=
  { call := x.call,
    left := decide (x.driverFound) }

theorem ApplyLeftContractImpl_ok : ApplyLeftContract.Satisfies ApplyLeftContractImpl := by
  discharge_po3 [ApplyLeftContract, ApplyLeftContractImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies (ApplyLeftContractImpl ∘ ComputeCallContractImpl) :=
  Contract.system_sound po1 po2 ComputeCallContractImpl_ok ApplyLeftContractImpl_ok
