import ContractForge
open ContractForge

-- 5.3.9/S2: Each of the other cabs on the train will be contacted using its functional number (registered by the other drivers prior to the establishment of the call).
-- compiles: True · rejects_bad_example: True · checked: True

structure FunctionalNumber where
  number : Nat
  deriving DecidableEq, Repr

structure Input where
  trainCabs : List FunctionalNumber
  callingCab : FunctionalNumber
  deriving DecidableEq, Repr

structure Output where
  contactedCabs : List FunctionalNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callingCab.number ≠ 0
  post := fun i o => o.contactedCabs = i.trainCabs.filter (fun fn => fn.number ≠ i.callingCab.number)

example : Spec.pre { trainCabs := [{ number := 1 }, { number := 2 }, { number := 3 }],
                     callingCab := { number := 2 } } ∧
          Spec.post { trainCabs := [{ number := 1 }, { number := 2 }, { number := 3 }],
                      callingCab := { number := 2 } }
                    { contactedCabs := [{ number := 1 }, { number := 3 }] } := by
  unfold Spec; decide
