import ContractForge
open ContractForge

-- 11.4.4: 11.4.4 When operating with location dependent addressing, no manual action shall be required to update the system when a mobile moves between locations. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  mobileId : Nat
  currentLocation : Nat
  newLocation : Nat
  deriving DecidableEq, Repr

structure Output where
  currentLocation : Nat
  newLocation : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.mobileId
  post := fun i o => o.currentLocation = i.currentLocation ∧
                     o.newLocation = i.newLocation

example : Spec.pre { mobileId := 1, currentLocation := 5, newLocation := 10 } ∧
          Spec.post { mobileId := 1, currentLocation := 5, newLocation := 10 }
                    { currentLocation := 5, newLocation := 10 } := by
  unfold Spec; decide
