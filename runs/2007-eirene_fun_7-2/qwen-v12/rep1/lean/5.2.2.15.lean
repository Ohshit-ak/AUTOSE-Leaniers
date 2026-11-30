import ContractForge
open ContractForge

-- 5.2.2.15: 5.2.2.15 The call shall continue until terminated by the calling driver, an authorised controller or the network. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  driverId : Nat
  status   : String
  deriving DecidableEq, Repr

structure Input where
  driverId : Nat
  status   : String
  terminatedByDriver : Bool
  terminatedByController : Bool
  networkTerminated : Bool
  deriving DecidableEq, Repr

structure Output where
  status   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.status = "active"
  post := fun i o => (o.status = "active" ↔
    (i.terminatedByDriver = true ∨
     i.terminatedByController = true ∨
     i.networkTerminated = true)) ∧
    (o.status = "terminated" ↔
    (i.terminatedByDriver = false ∧
     i.terminatedByController = false ∧
     i.networkTerminated = false))

example : Spec.pre { driverId := 1, status := "active", terminatedByDriver := false, terminatedByController := false, networkTerminated := false } ∧ Spec.post { driverId := 1, status := "active", terminatedByDriver := false, terminatedByController := false, networkTerminated := false } { status := "terminated" } := by
  unfold Spec; decide
