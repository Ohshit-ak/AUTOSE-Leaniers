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
    ∃ p ∈ i.message.splitOn ":", p.splitOn ".".length = 2 ∧
    ∃ t ∈ i.message.splitOn ":", t.splitOn ".".length = 2 ∧
    ∃ r ∈ i.message.splitOn ":", r.splitOn ".".length = 2) ∧
    (o.parsed = false → o.result = none) ∧
    o.result = some { patientID := i.message.splitOn ":"[0].splitOn "."[0],
                      testCode := i.message.splitOn ":"[1].splitOn "."[0],
                      result := i.message.splitOn ":"[2].splitOn "."[1] }

example : Spec.pre { message := "123456:A1:Positive" } ∧
          Spec.post { message := "123456:A1:Positive" }
                    { parsed := true, result := some { patientID := "123456", testCode := "A1", result := "Positive" } } := by
  unfold Spec; decide
