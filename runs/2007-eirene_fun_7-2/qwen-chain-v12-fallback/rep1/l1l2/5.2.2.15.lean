import ContractForge
open ContractForge

-- 5.2.2.15: 5.2.2.15 The call shall continue until terminated by the calling driver, an authorised controller or the network. (M)

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { status := if (x.terminatedByDriver = true ∨
     x.terminatedByController = true ∨
     x.networkTerminated = true) then "active" else if (x.terminatedByDriver = false ∧
     x.terminatedByController = false ∧
     x.networkTerminated = false) then "terminated" else "active" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
