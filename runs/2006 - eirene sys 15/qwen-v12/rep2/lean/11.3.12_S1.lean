import ContractForge
open ContractForge

-- 11.3.12/S1: The result of the deregistration procedure shall be sent back to the mobile.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  mobileId : Nat
  deriving DecidableEq, Repr

structure Output where
  success : Bool
  message : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.success = true ↔ i.mobileId < 100) ∧
                     (o.success = false → o.message = "Invalid mobile ID")

example : Spec.pre { mobileId := 50 } ∧
          Spec.post { mobileId := 50 }
                    { success := true, message := "" } := by
  unfold Spec; decide

example : Spec.pre { mobileId := 150 } ∧
          Spec.post { mobileId := 150 }
                    { success := false, message := "Invalid mobile ID" } := by
  unfold Spec; decide
