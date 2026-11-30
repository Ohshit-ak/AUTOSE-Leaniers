import ContractForge
open ContractForge

-- 3.4.2.9/S2: Specifically, contracting authorities must provide a way to receive electronic tenders and ensure those electronic tenders are not accessed until the prescribed time for opening them.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  tenders : List String
  prescribedTime : Nat
  currentTimestamp : Nat
  deriving DecidableEq, Repr

structure Output where
  tendersReceived : List String
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentTimestamp = 0
  post := fun i o => (o.accepted = true ↔ i.currentTimestamp < i.prescribedTime) ∧
                     (o.accepted = true → o.tendersReceived = i.tenders) ∧
                     (o.accepted = false → o.tendersReceived = [])

example : Spec.pre { tenders := ["tender1", "tender2"], prescribedTime := 100, currentTimestamp := 0 } ∧
          Spec.post { tenders := ["tender1", "tender2"], prescribedTime := 100, currentTimestamp := 0 }
                    { accepted := true, tendersReceived := ["tender1", "tender2"] } := by
  unfold Spec; decide
