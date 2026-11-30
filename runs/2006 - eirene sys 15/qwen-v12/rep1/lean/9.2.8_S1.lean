import ContractForge
open ContractForge

-- 9.2.8/S1: The functional numbers of the Shunting Team Members, Maintenance Team Members and Train Controller (and any associated MSISDN numbers) shall be stored as entries in the routing database of the home GSM-R network.
-- compiles: True · rejects_bad_example: True · checked: True

structure FunctionalNumber where
  team : String
  member : Nat
  deriving DecidableEq, Repr

structure MSISDN where
  number : String
  deriving DecidableEq, Repr

structure Input where
  routingDatabase : List FunctionalNumber
  deriving DecidableEq, Repr

structure Output where
  routingDatabase : List FunctionalNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.routingDatabase.Nodup ∧
                     (∀ fn ∈ o.routingDatabase, fn.team ∈ ["Shunting", "Maintenance", "Train Controller"]) ∧
                     (∀ fn ∈ o.routingDatabase, 1 ≤ fn.member) ∧
                     (o.routingDatabase.length > 0)

example : Spec.pre { routingDatabase := [{ team := "Shunting", member := 1 },
                                          { team := "Maintenance", member := 2 },
                                          { team := "Train Controller", member := 3 }] } ∧
          Spec.post { routingDatabase := [{ team := "Shunting", member := 1 },
                                           { team := "Maintenance", member := 2 },
                                           { team := "Train Controller", member := 3 }] }
                    { routingDatabase := [{ team := "Shunting", member := 1 },
                                          { team := "Maintenance", member := 2 },
                                          { team := "Train Controller", member := 3 }] } := by
  unfold Spec; decide
