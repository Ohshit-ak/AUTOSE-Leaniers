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
  routingDB : List FunctionalNumber
  MSISDNs   : List MSISDN
  deriving DecidableEq, Repr

structure Output where
  routingDB : List FunctionalNumber
  MSISDNs   : List MSISDN
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.routingDB.Nodup ∧ o.MSISDNs.Nodup ∧
                     (o.routingDB.length + o.MSISDNs.length = i.routingDB.length + i.MSISDNs.length) ∧
                     -- Shunting Team Members
                     (∀ fn ∈ o.routingDB, fn.team = "Shunting") ∨
                     (∀ fn ∈ i.routingDB, fn.team = "Shunting" → fn ∈ o.routingDB) ∧
                     -- Maintenance Team Members
                     (∀ fn ∈ o.routingDB, fn.team = "Maintenance") ∨
                     (∀ fn ∈ i.routingDB, fn.team = "Maintenance" → fn ∈ o.routingDB) ∧
                     -- Train Controllers
                     (∀ fn ∈ o.routingDB, fn.team = "TrainController") ∨
                     (∀ fn ∈ i.routingDB, fn.team = "TrainController" → fn ∈ o.routingDB) ∧
                     -- MSISDNs
                     (∀ msisdn ∈ o.MSISDNs, msisdn.number ∈ i.MSISDNs.map (fun msisdn => msisdn.number)) ∧
                     -- No additional entries
                     (o.routingDB.length = i.routingDB.length) ∧
                     (o.MSISDNs.length = i.MSISDNs.length)

example : Spec.pre { routingDB := [{ team := "Shunting", member := 1 },
                                    { team := "Maintenance", member := 2 },
                                    { team := "TrainController", member := 3 }],
                     MSISDNs := [{ number := "9876543210" }] } ∧
          Spec.post { routingDB := [{ team := "Shunting", member := 1 },
                                     { team := "Maintenance", member := 2 },
                                     { team := "TrainController", member := 3 }],
                      MSISDNs := [{ number := "9876543210" }] }
                    { routingDB := [{ team := "Shunting", member := 1 },
                                    { team := "Maintenance", member := 2 },
                                    { team := "TrainController", member := 3 }],
                      MSISDNs := [{ number := "9876543210" }] } := by
  unfold Spec; decide
