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
    i.message.toList.all (fun c => c.isAlphanum || c == ' ' || c == '-') ∧
    i.message.splitOn "-" = List.mkv 3 (fun _ => String.empty) (fun p t r => 
      { patientID := p.toNat, testCode := t, result := r }) o.parsed)

example : Spec.pre { message := "123456-A1-Positive" } ∧
          Spec.post { message := "123456-A1-Positive" }
                    { parsed := [{ patientID := 123456, testCode := "A1", result := "Positive" }], success := true } := by
  unfold Spec; decide
