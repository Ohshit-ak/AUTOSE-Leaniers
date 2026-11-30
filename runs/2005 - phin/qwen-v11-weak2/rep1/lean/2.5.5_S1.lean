import ContractForge
open ContractForge

-- 2.5.5/S1: Systems supporting OM must be able to receive, parse and process messages for laboratory results.
-- compiles: False · rejects_bad_example: None · checked: False

structure LaboratoryResult where
  patientID : Nat
  testCode  : String
  result    : String
  deriving DecidableEq, Repr

structure Input where
  message : String
  deriving DecidableEq, Repr

structure Output where
  parsed  : List LaboratoryResult
  success : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message ≠ ""
  post := fun i o => (o.success = true ↔
    i.message.toList.all (fun c => c.isDigit || c == ' ' || c == '-') ∧
    i.message.splitOn ' ' = List.mkArray (o.parsed.length + 1) (fun _ => "")
    && o.parsed.all (fun lr => lr.patientID = (i.message.splitOn ' ').[1].toNat &&
                                lr.testCode = (i.message.splitOn ' ').[2] &&
                                (i.message.splitOn ' ').[3] = lr.result))
    ∧ (o.success = false → o.parsed = [])

example : Spec.pre { message := "12345 ABCD Result" } ∧
          Spec.post { message := "12345 ABCD Result" }
                    { parsed := [{ patientID := 12345, testCode := "ABCD", result := "Result" }], success := true } := by
  unfold Spec; decide
