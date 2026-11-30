import ContractForge
open ContractForge

-- 9.2.3/S1: All Train Function Numbers and their associated MSISDN numbers shall be stored in the same routing database, which is the database of the GSM-R network in which the train is currently operating.
-- compiles: True · rejects_bad_example: True · checked: True

structure TrainFunctionNumber where
  functionNumber : Nat
  msisdn        : String
  deriving DecidableEq, Repr

structure RoutingDatabase where
  functionNumbers : List TrainFunctionNumber
  deriving DecidableEq, Repr

structure Input where
  trainFunctionNumbers : List TrainFunctionNumber
  currentGsmRNetwork   : String
  deriving DecidableEq, Repr

structure Output where
  routingDatabase : RoutingDatabase
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentGsmRNetwork ≠ ""
  post := fun i o => o.routingDatabase.functionNumbers.length = i.trainFunctionNumbers.length ∧
                     ∀ fn ∈ i.trainFunctionNumbers, o.routingDatabase.functionNumbers.contains fn = true

example : Spec.pre { trainFunctionNumbers := [{ functionNumber := 1, msisdn := "1234567890" }],
                     currentGsmRNetwork := "networkA" } ∧
          Spec.post { trainFunctionNumbers := [{ functionNumber := 1, msisdn := "1234567890" }],
                      currentGsmRNetwork := "networkA" }
                    { routingDatabase := { functionNumbers := [{ functionNumber := 1, msisdn := "1234567890" }] } } := by
  unfold Spec; decide
