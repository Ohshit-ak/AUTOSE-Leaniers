import ContractForge
open ContractForge

-- 5.2.3.36: 5.2.3.36 Where an on-train bus is connected to the Cab radio, deregistration of functional numbers can be performed on an individual basis and also by the train driver, by one action for all users (including the driver), at the end of the journey when the train number is no longer associated with the train. (O) Register and deregister stock number (engine/coach number)

-- L0 spec

structure Train where
  trainNumber : String
  users       : List String
  deriving DecidableEq, Repr

structure Input where
  trainNumber : String
  deregister  : Bool
  users       : List String
  deriving DecidableEq, Repr

structure Output where
  trainNumber : String
  users       : List String
  action      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumber ≠ "" ∧ i.users.Nodup
  post := fun i o => (o.action = "Deregister individual user" ↔
    i.deregister = true ∧ i.users.length = 1) ∧
    (o.action = "Deregister all users" ↔
    i.deregister = true ∧ i.users.length > 1) ∧
    (o.action = "Register stock number" ↔
    i.deregister = false) ∧
    (o.trainNumber = i.trainNumber) ∧
    (o.users = i.users)

example : Spec.pre { trainNumber := "12345", users := ["driver", "conductor"], deregister := false } ∧
          Spec.post { trainNumber := "12345", users := ["driver", "conductor"], deregister := false }
                    { trainNumber := "12345", users := ["driver", "conductor"], action := "Register stock number" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { trainNumber := x.trainNumber,
    users := x.users,
    action := if x.deregister = true ∧ x.users.length = 1 then "Deregister individual user" else if x.deregister = true ∧ x.users.length > 1 then "Deregister all users" else if x.deregister = false then "Register stock number" else "No action" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
