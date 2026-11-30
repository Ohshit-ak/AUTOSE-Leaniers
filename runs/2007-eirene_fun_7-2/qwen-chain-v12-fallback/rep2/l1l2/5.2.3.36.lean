import ContractForge
open ContractForge

-- 5.2.3.36: 5.2.3.36 Where an on-train bus is connected to the Cab radio, deregistration of functional numbers can be performed on an individual basis and also by the train driver, by one action for all users (including the driver), at the end of the journey when the train number is no longer associated with the train. (O) Register and deregister stock number (engine/coach number)

-- L0 spec

structure Input where
  trainNumber : String
  users       : List String
  deriving DecidableEq, Repr

structure Output where
  trainNumber : String
  users       : List String
  deregistered : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumber ≠ "" ∧ i.users.Nodup
  post := fun i o =>
    (o.deregistered = true ↔
      (i.users.length = 1 ∧ i.users.contains "driver" ∨
       i.users.length = 0 ∧ i.trainNumber.isEmpty) ∧
      o.trainNumber = i.trainNumber ∧
      o.users = i.users) ∧
    (o.deregistered = false →
      o.trainNumber = i.trainNumber ∧
      o.users = i.users)

example : Spec.pre { trainNumber := "12345", users := ["driver", "engine1", "engine2"] } ∧ Spec.post { trainNumber := "12345", users := ["driver", "engine1", "engine2"] } { trainNumber := "12345", users := ["driver", "engine1", "engine2"], deregistered := false } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  deregistered : Bool
  trainNumber : String
  users : List String
  deriving DecidableEq, Repr

def ComputeDeregistrationContract : Contract Input Mid where
  pre  := fun i => i.trainNumber ≠ "" ∧ i.users.Nodup
  post := fun i m => (m.deregistered = true ↔
                     (i.users.length = 1 ∧ i.users.contains "driver" ∨
                      i.users.length = 0 ∧ i.trainNumber.isEmpty) ∧
                     m.trainNumber = i.trainNumber ∧
                     m.users = i.users) ∧ m.trainNumber = i.trainNumber ∧ m.users = i.users

def ApplyDeregistrationContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.deregistered = m.deregistered ∧
                     o.trainNumber = m.trainNumber ∧
                     o.users = m.users ∧
                     (o.deregistered = true ↔
                      (m.users.length = 1 ∧ m.users.contains "driver" ∨
                       m.users.length = 0 ∧ m.trainNumber.isEmpty) ∧
                      o.trainNumber = m.trainNumber ∧
                      o.users = m.users)

theorem po1 : Contract.Compatible ComputeDeregistrationContract ApplyDeregistrationContract := by
  discharge_po1 [ComputeDeregistrationContract, ApplyDeregistrationContract, Spec]

theorem po2 : Contract.Refines (ComputeDeregistrationContract.seq ApplyDeregistrationContract) Spec := by
  discharge_po2 [ComputeDeregistrationContract, ApplyDeregistrationContract, Spec]

-- L2 ComputeDeregistrationContract (success=True)

def ComputeDeregistrationContractImpl (x : Input) : Mid :=
  { deregistered := decide (x.users.length = 1 ∧ x.users.contains "driver" ∨ x.users.length = 0 ∧ x.trainNumber.isEmpty),
    trainNumber := x.trainNumber,
    users := x.users }

theorem ComputeDeregistrationContractImpl_ok : ComputeDeregistrationContract.Satisfies ComputeDeregistrationContractImpl := by
  discharge_po3 [ComputeDeregistrationContract, ComputeDeregistrationContractImpl]

-- L2 ApplyDeregistrationContract (success=False)

def ApplyDeregistrationContractImpl (x : Mid) : Output :=
  { trainNumber := x.trainNumber,
    users := x.users,
    deregistered := decide (x.users.length = 1 ∧ x.users.contains "driver" ∨ x.users.length = 0 ∧ x.trainNumber.isEmpty) }
