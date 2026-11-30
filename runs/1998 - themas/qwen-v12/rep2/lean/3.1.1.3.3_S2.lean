import ContractForge
open ContractForge

-- 3.1.1.3.3/S2: The maximum number of concurrently running units shall be read from the initialization file and stored in the THEMAS system.
-- compiles: False · rejects_bad_example: None · checked: False

structure UnitDefinition where
  unitId : Nat
  maxConcurrent : Nat
  deriving DecidableEq, Repr

structure Input where
  initializationFile : String
  deriving DecidableEq, Repr

structure Output where
  maxConcurrentUnits : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.initializationFile ≠ ""
  post := fun i o => o.maxConcurrentUnits = (i.initializationFile.toList.filter (fun c => c == '1' || c == '2' || c == '3' || c == '4' || c == '5' || c == '6' || c == '7' || c == '8' || c == '9' || c == '0').takeWhile (fun c => c == '1' || c == '2' || c == '3' || c == '4' || c == '5' || c == '6' || c == '7' || c == '8' || c == '9' || c == '0').last.getD 0)

example : Spec.pre { initializationFile := "12345" } ∧
          Spec.post { initializationFile := "12345" }
                    { maxConcurrentUnits := 5 } := by
  unfold Spec; decide
