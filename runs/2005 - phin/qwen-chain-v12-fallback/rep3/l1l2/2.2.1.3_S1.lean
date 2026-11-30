import ContractForge
open ContractForge

-- 2.2.1.3/S1: Systems supporting OM must have the capability to capture data about locations involved in an OM investigation, including: name (if applicable), type (e.g., floor, building, room, store), street address, city, state, zip code, country, GPS coordinates, and other specific details (e.g., a specific building on a campus, a business branch location, a local chapter's meeting hall)

-- L0 spec

structure Location where
  name        : Option String
  locationType: String
  street      : String
  city        : String
  state       : String
  zipCode     : String
  country     : String
  gpsCoords   : String
  otherDetails: String
  deriving DecidableEq, Repr

structure Input where
  locations : List Location
  deriving DecidableEq, Repr

structure Output where
  locations : List Location
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.locations.Nodup
  post := fun i o => o.locations = i.locations.filter (fun l => l.name.isSome ∨ l.locationType ≠ "" ∨ l.street ≠ "" ∨ l.city ≠ "" ∨ l.state ≠ "" ∨ l.zipCode ≠ "" ∨ l.country ≠ "" ∨ l.gpsCoords ≠ "" ∨ l.otherDetails ≠ "")

example : Spec.pre { locations := [{ name := none, locationType := "floor", street := "123 Main St", city := "Anytown", state := "CA", zipCode := "90210", country := "USA", gpsCoords := "34.052231,-118.243683", otherDetails := "Meeting hall" }] } ∧
          Spec.post { locations := [{ name := none, locationType := "floor", street := "123 Main St", city := "Anytown", state := "CA", zipCode := "90210", country := "USA", gpsCoords := "34.052231,-118.243683", otherDetails := "Meeting hall" }] }
                    { locations := [{ name := none, locationType := "floor", street := "123 Main St", city := "Anytown", state := "CA", zipCode := "90210", country := "USA", gpsCoords := "34.052231,-118.243683", otherDetails := "Meeting hall" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { locations := x.locations.filter (fun l => l.name.isSome ∨ l.locationType ≠ "" ∨ l.street ≠ "" ∨ l.city ≠ "" ∨ l.state ≠ "" ∨ l.zipCode ≠ "" ∨ l.country ≠ "" ∨ l.gpsCoords ≠ "" ∨ l.otherDetails ≠ "") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
