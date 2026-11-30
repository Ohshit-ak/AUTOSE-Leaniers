import ContractForge
open ContractForge

-- 3.3.1.6/S2: The TCS shall have an interface to a source of current navigation information. [SSS321] As a minimum this information will include the location of all data terminals, launch and recovery sites, and the controlling TCS.

-- L0 spec

structure Input where
  locationData : List String
  deriving DecidableEq, Repr

structure Output where
  geopositionalData : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.locationData.Nodup
  post := fun i o => o.geopositionalData.Nodup ∧
                     (∀ loc ∈ i.locationData, loc ∈ o.geopositionalData)

example : Spec.pre { locationData := ["term1", "site1", "term2"] } ∧
          Spec.post { locationData := ["term1", "site1", "term2"] }
                    { geopositionalData := ["term1", "site1", "term2"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { geopositionalData := x.locationData }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
