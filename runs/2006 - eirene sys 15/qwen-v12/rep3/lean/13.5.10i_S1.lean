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
  formatExpected : String
  deriving DecidableEq, Repr

structure Output where
  decoded : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message.format = "A" ∨ i.message.format = "B"
  post := fun i o => (o.decoded = "Format A decoded" ↔ i.message.format = "A" ∧ i.formatExpected = "A") ∧
                     (o.decoded = "Format B decoded" ↔ i.message.format = "B" ∧ i.formatExpected = "B")

example : Spec.pre { message := { format := "A", content := "A123" }, formatExpected := "A" } ∧
          Spec.post { message := { format := "A", content := "A123" }, formatExpected := "A" }
                    { decoded := "Format A decoded" } := by
  unfold Spec; decide

example : Spec.pre { message := { format := "A", content := "test" }, formatExpected := "A" } ∧
          Spec.post { message := { format := "A", content := "test" }, formatExpected := "A" }
                    { decoded := "Format A decoded" } := by
  unfold Spec; decide
