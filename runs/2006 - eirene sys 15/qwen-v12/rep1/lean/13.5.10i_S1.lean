import ContractForge
open ContractForge

-- 13.5.10i/S1: Confirmation centres shall be capable of decoding messages in either format A or B.
-- compiles: True · rejects_bad_example: True · checked: True

structure Message where
  format : String
  content : String
  deriving DecidableEq, Repr

structure Input where
  message : Message
  deriving DecidableEq, Repr

structure Output where
  decoded : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message.format = "A" ∨ i.message.format = "B"
  post := fun i o => o.decoded = if i.message.format = "A" then "Format A decoded" else "Format B decoded"

example : Spec.pre { message := { format := "A", content := "some content" } } ∧
          Spec.post { message := { format := "A", content := "some content" } }
                    { decoded := "Format A decoded" } := by
  unfold Spec; decide
