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
  deregister  : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.trainNumber ≠ "" ∧ i.users.Nodup
  post := fun i o =>
    (o.action = "Deregister individual user" ↔ i.deregister = true ∧ o.users.length = 1) ∧
    (o.action = "Deregister all users" ↔ i.deregister = true ∧ o.users.length = i.users.length) ∧
    (o.action = "Register stock number" ↔ i.deregister = false ∧ o.users.length = i.users.length) ∧
    o.deregister = i.deregister

example : Spec.pre { trainNumber := "1234", deregister := true, users := ["user1", "user2"] } ∧ Spec.post { trainNumber := "1234", deregister := true, users := ["user1", "user2"] } { trainNumber := "1234", users := ["user1"], action := "Deregister individual user", deregister := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { trainNumber := x.trainNumber,
    users := if x.deregister then
              if x.users.length = 1 then
                x.users
              else
                List.take x.users 1
            else
              x.users,
    action := if x.deregister then
               if x.users.length = 1 then
                 "Deregister individual user"
               else
                 "Deregister all users"
             else
               "Register stock number",
    deregister := x.deregister }
