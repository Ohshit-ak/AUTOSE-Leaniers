import ContractForge
open ContractForge

-- 9.2.5/S1: The Engine Function Number(s) and associated MSISDN numbers shall at any time be stored as an entry in the routing database of the home GSM-R network6 of the engine.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  engineNumber : String
  msisdn       : String
  routingDatabase : List String
  deriving DecidableEq, Repr

structure Output where
  engineNumber : String
  msisdn       : String
  routingDatabase : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.engineNumber ≠ "" ∧ i.msisdn ≠ ""
  post := fun i o => o.engineNumber = i.engineNumber ∧
                     o.msisdn = i.msisdn ∧
                     o.routingDatabase.length = i.routingDatabase.length + 1 ∧
                     ∃ db ∈ o.routingDatabase, db = i.engineNumber ++ " " ++ i.msisdn

example : Spec.pre { engineNumber := "123456", msisdn := "789012", routingDatabase := ["old1 old2"] } ∧
          Spec.post { engineNumber := "123456", msisdn := "789012", routingDatabase := ["123456 789012", "old1 old2"] }
                    { engineNumber := "123456", msisdn := "789012", routingDatabase := ["123456 789012", "old1 old2"] } := by
  unfold Spec; decide
