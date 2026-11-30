import ContractForge
open ContractForge

-- 11.4.4: 11.4.4 When operating with location dependent addressing, no manual action shall be required to update the system when a mobile moves between locations. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  mobileId : Nat
  oldLocation : Nat
  newLocation : Nat
  manualUpdateRequired : Bool
  deriving DecidableEq, Repr

structure Output where
  updated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mobileId ≠ 0 ∧ i.oldLocation < 100 ∧ i.newLocation < 100
  post := fun i o => o.updated = true ↔
    (i.oldLocation ≠ i.newLocation ∧ ¬i.manualUpdateRequired) ∨
    (i.oldLocation = i.newLocation)

example : Spec.pre { mobileId := 1, oldLocation := 10, newLocation := 20, manualUpdateRequired := false } ∧ Spec.post { mobileId := 1, oldLocation := 10, newLocation := 20, manualUpdateRequired := false } { updated := true } := by
  unfold Spec; decide
