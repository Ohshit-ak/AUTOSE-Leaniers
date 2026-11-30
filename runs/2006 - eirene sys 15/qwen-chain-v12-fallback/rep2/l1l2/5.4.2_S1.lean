import ContractForge
open ContractForge

-- 5.4.2/S1: Upon switch on, the Cab radio shall be registered with a mobile network (see section 10.5).

-- L0 spec

structure Registration where
  network : String
  deriving DecidableEq, Repr

structure Input where
  cabRadio : String
  deriving DecidableEq, Repr

structure Output where
  cabRadio : String
  registered : Bool
  network : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cabRadio ≠ ""
  post := fun i o => o.registered = true ∧ o.cabRadio = i.cabRadio ∧
                     (o.network = "registeredNetwork" ↔ true)

example : Spec.pre { cabRadio := "CAB123" } ∧
          Spec.post { cabRadio := "CAB123" }
                    { registered := true, cabRadio := "CAB123", network := "registeredNetwork" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { cabRadio := x.cabRadio,
    registered := true,
    network := if true then "registeredNetwork" else "notRegisteredNetwork" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
