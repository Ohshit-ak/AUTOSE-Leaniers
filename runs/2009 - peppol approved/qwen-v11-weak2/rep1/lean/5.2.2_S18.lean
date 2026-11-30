import ContractForge
open ContractForge

-- 5.2.2/S18: The VCD will be dependent on a number of services that rely on manual and semi-automated input.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  manualInput : Nat
  semiAutomatedInput : Nat
  deriving DecidableEq, Repr

structure Output where
  dependentServices : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.manualInput > 0 ∧ i.semiAutomatedInput > 0
  post := fun i o => o.dependentServices = i.manualInput + i.semiAutomatedInput

example : Spec.pre { manualInput := 3, semiAutomatedInput := 2 } ∧
          Spec.post { manualInput := 3, semiAutomatedInput := 2 }
                    { dependentServices := 5 } := by
  unfold Spec; decide
