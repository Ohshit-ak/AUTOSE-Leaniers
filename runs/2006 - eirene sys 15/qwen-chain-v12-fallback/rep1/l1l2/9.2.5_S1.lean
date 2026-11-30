import ContractForge
open ContractForge

-- 9.2.5/S1: The Engine Function Number(s) and associated MSISDN numbers shall at any time be stored as an entry in the routing database of the home GSM-R network6 of the engine.

-- L0 spec

structure RoutingEntry where
  engineNumber : String
  msisdn      : String
  deriving DecidableEq, Repr

structure Input where
  engineNumbers : List String
  msisdns       : List String
  routingDatabase : List RoutingEntry
  deriving DecidableEq, Repr

structure Output where
  routingDatabase : List RoutingEntry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.engineNumbers.Nodup ∧ i.msisdns.Nodup
  post := fun i o => o.routingDatabase.Nodup ∧
                     (∀ e ∈ i.engineNumbers, ∃ r ∈ o.routingDatabase, r.engineNumber = e) ∧
                     (∀ m ∈ i.msisdns, ∃ r ∈ o.routingDatabase, r.msisdn = m)

example : Spec.pre { engineNumbers := ["1234567890", "1234567891"], msisdns := ["9876543210", "9876543209"], routingDatabase := [] } ∧
          Spec.post { engineNumbers := ["1234567890", "1234567891"], msisdns := ["9876543210", "9876543209"], routingDatabase := [] }
                    { routingDatabase := [{ engineNumber := "1234567890", msisdn := "9876543210" },
                                          { engineNumber := "1234567891", msisdn := "9876543209" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { routingDatabase := x.engineNumbers.map (fun e => { engineNumber := e, msisdn := "" }) ++ x.msisdns.map (fun m => { engineNumber := "", msisdn := m }) }
