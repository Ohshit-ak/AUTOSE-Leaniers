import ContractForge
open ContractForge

-- 11.3.12/S1: The result of the deregistration procedure shall be sent back to the mobile.
-- compiles: True · rejects_bad_example: True · checked: True

structure Mobile where
  message : String
  deriving DecidableEq, Repr

structure Input where
  mobileId : Nat
  outcome  : Bool
  deriving DecidableEq, Repr

structure Output where
  mobile : Mobile
  success : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mobileId > 0
  post := fun i o => (o.success = true ↔
    o.mobile.message = s!"Deregistration of mobile {i.mobileId} was successful.") ∧
                     (o.success = false ↔
    o.mobile.message = s!"Deregistration of mobile {i.mobileId} failed.") ∧
                     (o.success = true ↔ i.outcome = true) ∧
                     (o.success = false ↔ i.outcome = false)

example : Spec.pre { mobileId := 1, outcome := true } ∧
          Spec.post { mobileId := 1, outcome := true } { mobile := { message := "Deregistration of mobile 1 was successful." }, success := true } := by
  unfold Spec; decide

example : Spec.pre { mobileId := 1, outcome := false } ∧
          Spec.post { mobileId := 1, outcome := false } { mobile := { message := "Deregistration of mobile 1 failed." }, success := false } := by
  unfold Spec; decide
