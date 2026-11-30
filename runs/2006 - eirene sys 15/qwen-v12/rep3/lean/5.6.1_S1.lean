import ContractForge
open ContractForge

-- 5.6.1/S1: Incoming calls to the Cab radio shall be routed to the correct on-train user or device using information contained in the sub-addressing field.
-- compiles: True · rejects_bad_example: True · checked: True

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
