import ContractForge
open ContractForge

-- 2.5.5/S1: Systems supporting OM must be able to receive, parse and process messages for laboratory results.
-- compiles: False · rejects_bad_example: None · checked: False

structure LaboratoryResult where
  patientID : String
  testCode  : String
  result    : String
  deriving DecidableEq, Repr

structure Input where
  message : String
  deriving DecidableEq, Repr

structure Output where
  parsed  : Bool
  result  : Option LaboratoryResult
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message ≠ ""
  post := fun i o => (o.parsed = true ↔
    i.message.toList.all Char.isAlphanum = true ∧
    i.message.splitOn ":".length = 3 ∧
    ∃ p ∈ i.message.splitOn ":", ∃ t ∈ i.message.splitOn ":", ∃ r ∈ i.message.splitOn ":",
      p.all Char.isDigit = true ∧
      t.all Char.isAlnum = true ∧
      r.all Char.isAlnum = true) ∧
    (o.parsed = true → o.result = some { patientID := i.message.splitOn ":"[0],
                                         testCode := i.message.splitOn ":"[1],
                                         result := i.message.splitOn ":"[2] })

example : Spec.pre { message := "1234567890:A1:B1" } ∧
          Spec.post { message := "1234567890:A1:B1" }
                    { parsed := true, result := some { patientID := "1234567890",
                                                       testCode := "A1",
                                                       result := "B1" } } := by
  unfold Spec; decide
