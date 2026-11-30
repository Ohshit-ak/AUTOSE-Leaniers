import ContractForge
open ContractForge

-- 5.2.2/S18: The VCD will be dependent on a number of services that rely on manual and semi-automated input.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  services : List String
  deriving DecidableEq, Repr

structure Output where
  manualInput : Bool
  semiAutoInput : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.services.length > 0
  post := fun i o => o.manualInput = true ∧ o.semiAutoInput = true

example : Spec.pre { services := ["service1", "service2"] } ∧
          Spec.post { services := ["service1", "service2"] }
                     { manualInput := true, semiAutoInput := true } := by
  unfold Spec; decide
