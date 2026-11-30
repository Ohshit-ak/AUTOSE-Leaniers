import ContractForge
open ContractForge

-- 13.5.10i/S1: Confirmation centres shall be capable of decoding messages in either format A or B.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  message : String
  deriving DecidableEq, Repr

structure Output where
  decoded : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message ≠ ""
  post := fun i o => o.decoded = true ↔
    (i.message.toList.all (fun c => c == 'A' ∨ c == 'B') = true)

example : Spec.pre { message := "AB" } ∧
          Spec.post { message := "AB" }
                    { decoded := true } := by
  unfold Spec; decide
