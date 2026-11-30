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

def ApplyConditionContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.left = true ↔ m.driverFound) ∧
                     o.call = m.call ∧
                     o.call.members.length = m.call.members.length

theorem po1 : Contract.Compatible ComputeCallContract ApplyConditionContract := by
  discharge_po1 [ComputeCallContract, ApplyConditionContract, Spec]

theorem po2 : Contract.Refines (ComputeCallContract.seq ApplyConditionContract) Spec := by
  discharge_po2 [ComputeCallContract, ApplyConditionContract, Spec]

-- L2 ComputeCallContract (success=False)

def ComputeCallContractImpl (x : Input) : Mid :=
  { call := x.call,
    driverFound := x.call.members.any fun m => m.name = "driver",
    name := x.call.members.find? fun m => m.name = "driver" | "" }

-- L2 ApplyConditionContract (success=True)

def ApplyConditionContractImpl (x : Mid) : Output :=
  { call := x.call,
    left := decide (x.driverFound) }

theorem ApplyConditionContractImpl_ok : ApplyConditionContract.Satisfies ApplyConditionContractImpl := by
  discharge_po3 [ApplyConditionContract, ApplyConditionContractImpl]
