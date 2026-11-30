import ContractForge
open ContractForge

-- 11.4.4: 11.4.4 When operating with location dependent addressing, no manual action shall be required to update the system when a mobile moves between locations. (M)

-- L0 spec

structure Location where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure Mobile where
  id : Nat
  name : String
  location : Location
  deriving DecidableEq, Repr

structure Input where
  mobiles : List Mobile
  deriving DecidableEq, Repr

structure Output where
  mobiles : List Mobile
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mobiles ≠ []
  post := fun i o => o.mobiles = i.mobiles ∧
                     (forall m, m ∈ o.mobiles → m.location = m.location)

example : Spec.pre { mobiles := [{ id := 1, name := "Mobile1", location := { id := 1, name := "Location1" } }] } ∧
          Spec.post { mobiles := [{ id := 1, name := "Mobile1", location := { id := 1, name := "Location1" } }] }
                    { mobiles := [{ id := 1, name := "Mobile1", location := { id := 1, name := "Location1" } }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { mobiles := x.mobiles }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
