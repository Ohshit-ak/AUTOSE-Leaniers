import ContractForge
open ContractForge

-- 2.2.1.3/S1: Systems supporting OM must have the capability to capture data about locations involved in an OM investigation, including: name (if applicable), type (e.g., floor, building, room, store), street address, city, state, zip code, country, GPS coordinates, and other specific details (e.g., a specific building on a campus, a business branch location, a local chapter's meeting hall)
-- compiles: True · rejects_bad_example: True · checked: True

structure Location where
  name         : Option String
  locationType : String
  streetAddress: String
  city         : String
  state        : String
  zipCode      : String
  country      : String
  gpsCoordinates: String
  otherDetails : String
  deriving DecidableEq, Repr

structure Input where
  location : Location
  hasData  : Bool
  deriving DecidableEq, Repr

structure Output where
  name         : Option String
  locationType : String
  streetAddress: String
  city         : String
  state        : String
  zipCode      : String
  country      : String
  gpsCoordinates: String
  otherDetails : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.hasData
  post := fun i o => (o.name = i.location.name) ∧
                     (o.locationType = i.location.locationType) ∧
                     (o.streetAddress = i.location.streetAddress) ∧
                     (o.city = i.location.city) ∧
                     (o.state = i.location.state) ∧
                     (o.zipCode = i.location.zipCode) ∧
                     (o.country = i.location.country) ∧
                     (o.gpsCoordinates = i.location.gpsCoordinates) ∧
                     (o.otherDetails = i.location.otherDetails) ∧
                     (¬i.hasData → o.name = none ∧ o.locationType = "" ∧ o.streetAddress = "" ∧ o.city = "" ∧ o.state = "" ∧ o.zipCode = "" ∧ o.country = "" ∧ o.gpsCoordinates = "" ∧ o.otherDetails = "")

example : Spec.pre { location := { name := none, locationType := "", streetAddress := "", city := "", state := "", zipCode := "", country := "", gpsCoordinates := "", otherDetails := "" }, hasData := true } ∧ Spec.post { location := { name := none, locationType := "", streetAddress := "", city := "", state := "", zipCode := "", country := "", gpsCoordinates := "", otherDetails := "" }, hasData := true } { name := none, locationType := "", streetAddress := "", city := "", state := "", zipCode := "", country := "", gpsCoordinates := "", otherDetails := "" } := by
  unfold Spec; decide
