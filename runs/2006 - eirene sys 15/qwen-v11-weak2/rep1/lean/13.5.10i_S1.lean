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
    (i.message.toList.all Char.isDigit = true ∧ i.message.length = 6) ∨
    (i.message.toList.all (fun c => c == 'A' ∨ c == 'B' ∨ c == 'C' ∨ c == 'D' ∨ c == 'E' ∨ c == 'F' ∨ c == 'G' ∨ c == 'H' ∨ c == 'I' ∨ c == 'J' ∨ c == 'K' ∨ c == 'L' ∨ c == 'M' ∨ c == 'N' ∨ c == 'O' ∨ c == 'P' ∨ c == 'Q' ∨ c == 'R' ∨ c == 'S' ∨ c == 'T' ∨ c == 'U' ∨ c == 'V' ∨ c == 'W' ∨ c == 'X' ∨ c == 'Y' ∨ c == 'Z') = true ∧ i.message.length = 10)

example : Spec.pre { message := "123456" } ∧ Spec.post { message := "123456" } { decoded := true } := by
  unfold Spec; decide
