import ContractForge
open ContractForge

-- 11.3.12/S1: The result of the deregistration procedure shall be sent back to the mobile.

-- L0 spec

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

-- L1 architecture (mode=chain, success=False)

structure Mid where
  message : String
  mobileId : Nat
  deriving DecidableEq, Repr

def ComputeMessageContract : Contract Input Mid where
  pre  := fun i => i.mobileId > 0
  post := fun i m => (m.message = s!"Deregistration of mobile {i.mobileId} was successful." ↔ i.outcome = true ∧
                     m.message = s!"Deregistration of mobile {i.mobileId} failed." ↔ i.outcome = false) ∧ m.mobileId = i.mobileId

def ApplyMessageContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.success = true ↔ m.message = s!"Deregistration of mobile {m.mobileId} was successful." ∧
                     o.success = false ↔ m.message = s!"Deregistration of mobile {m.mobileId} failed."


