import ContractForge
open ContractForge

-- 9.2.5/S1: The Engine Function Number(s) and associated MSISDN numbers shall at any time be stored as an entry in the routing database of the home GSM-R network6 of the engine.
-- compiles: False · rejects_bad_example: None · checked: False

structure RoutingEntry where
  engineNumber  : String
  msisdn        : String
  deriving DecidableEq, Repr

structure Input where
  engineNumbers : List String
  msisdns       : List String
  deriving DecidableEq, Repr

structure Output where
  routingDatabase : List RoutingEntry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.engineNumbers.Nodup ∧ i.msisdns.Nodup
  post := fun i o => o.routingDatabase.length = i.engineNumbers.length ∧
                     (∀ e ∈ i.engineNumbers, ∃ r ∈ o.routingDatabase, r.engineNumber = e ∧ r.msisdn = i.msisdns.find? e.getD "")

example : Spec.pre { engineNumbers := ["1234567890", "1234567891"], msisdns := ["9876543210", "9876543209"] } ∧
          Spec.post { engineNumbers := ["1234567890", "1234567891"], msisdns := ["9876543210", "9876543209"] }
                    { routingDatabase := [{ engineNumber := "1234567890", msisdn := "9876543210" },
                                          { engineNumber := "1234567891", msisdn := "9876543209" }] } := by
  unfold Spec; decide
