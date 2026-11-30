import ContractForge
open ContractForge

-- 5.6.1/S1: Incoming calls to the Cab radio shall be routed to the correct on-train user or device using information contained in the sub-addressing field.

-- L0 spec

structure SubAddress where
  user : String
  device : String
  deriving DecidableEq, Repr

structure Input where
  subAddress : SubAddress
  call : String
  users : List String
  devices : List String
  deriving DecidableEq, Repr

structure Output where
  routedTo : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.call ≠ "" ∧
                 (i.subAddress.user ≠ "" ∨ i.subAddress.device ≠ "")
  post := fun i o => (o.routedTo = i.subAddress.user ↔
                       i.users.contains i.subAddress.user) ∧
                     (o.routedTo = i.subAddress.device ↔
                       i.devices.contains i.subAddress.device) ∧
                     (o.routedTo = "" ↔
                       (i.subAddress.user = "" ∧ i.subAddress.device = ""))

example : Spec.pre { subAddress := { user := "", device := "radio" },
                     call := "incoming call", users := ["user1", "user2"],
                     devices := ["radio", "phone"] } ∧
          Spec.post { subAddress := { user := "", device := "radio" },
                      call := "incoming call", users := ["user1", "user2"],
                      devices := ["radio", "phone"] }
                    { routedTo := "radio" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { routedTo := if x.users.contains x.subAddress.user then x.subAddress.user else if x.devices.contains x.subAddress.device then x.subAddress.device else if (x.subAddress.user = "" ∧ x.subAddress.device = "") then "" else "not found" }
