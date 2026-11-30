import ContractForge
open ContractForge

-- 3.4.2.9/S2: Specifically, contracting authorities must provide a way to receive electronic tenders and ensure those electronic tenders are not accessed until the prescribed time for opening them.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  tenders : List String
  prescribedTime : Nat
  deriving DecidableEq, Repr

structure Output where
  tenders : List String
  accessed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.tenders.Nodup
  post := fun i o => (o.accessed = true ↔ i.prescribedTime = 0) ∧
                     (o.accessed = false ↔ i.prescribedTime > 0)

example : Spec.pre { tenders := ["tender1", "tender2"], prescribedTime := 5 } ∧ Spec.post { tenders := ["tender1", "tender2"], prescribedTime := 5 } { tenders := ["tender1", "tender2"], accessed := false } := by
  unfold Spec; decide
