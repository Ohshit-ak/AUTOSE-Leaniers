import ContractForge
open ContractForge

-- 9.2.8/S1: The functional numbers of the Shunting Team Members, Maintenance Team Members and Train Controller (and any associated MSISDN numbers) shall be stored as entries in the routing database of the home GSM-R network.

-- L0 spec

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

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { routingDB := x.routingDB.filter (fun fn => decide (fn.team = "Shunting" ∨ fn.team = "Maintenance" ∨ fn.team = "TrainController")),
    MSISDNs := x.MSISDNs.filter (fun msisdn => decide (msisdn.number ∈ x.MSISDNs.map (fun msisdn => msisdn.number))) }
