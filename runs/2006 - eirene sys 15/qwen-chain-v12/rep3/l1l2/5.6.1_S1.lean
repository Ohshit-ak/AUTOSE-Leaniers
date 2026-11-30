import ContractForge
open ContractForge

-- 5.6.1/S1: Incoming calls to the Cab radio shall be routed to the correct on-train user or device using information contained in the sub-addressing field.

-- L0 spec

structure Input where
  subAddress : String
  users      : List String
  devices    : List String
  deriving DecidableEq, Repr

structure Output where
  routedTo : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.subAddress ≠ ""
  post := fun i o => (o.routedTo = i.users.headD "" ∧ i.users.contains i.subAddress) ∨
                     (o.routedTo = i.devices.headD "" ∧ i.devices.contains i.subAddress)

example : Spec.pre { subAddress := "123", users := ["123"], devices := [] } ∧
          Spec.post { subAddress := "123", users := ["123"], devices := [] }
                    { routedTo := "123" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { routedTo := x.users.headD "" }
