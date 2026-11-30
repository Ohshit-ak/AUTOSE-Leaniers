import ContractForge
open ContractForge

-- 2.2.1.3/S1: Systems supporting OM must have the capability to capture data about locations involved in an OM investigation, including: name (if applicable), type (e.g., floor, building, room, store), street address, city, state, zip code, country, GPS coordinates, and other specific details (e.g., a specific building on a campus, a business branch location, a local chapter's meeting hall)
-- compiles: True · rejects_bad_example: None · checked: False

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
  deriving DecidableEq, Repr

structure Output where
  location : Location
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.location.name ≠ "" ∨
                   i.location.locationType ≠ "" ∨
                   i.location.streetAddress ≠ "" ∨
                   i.location.city ≠ "" ∨
                   i.location.state ≠ "" ∨
                   i.location.zipCode ≠ "" ∨
                   i.location.country ≠ "" ∨
                   i.location.gpsCoordinates ≠ "" ∨
                   i.location.otherDetails ≠ ""
  post := fun i o => o.location.name = i.location.name ∧
                     o.location.locationType = i.location.locationType ∧
                     o.location.streetAddress = i.location.streetAddress ∧
                     o.location.city = i.location.city ∧
                     o.location.state = i.location.state ∧
                     o.location.zipCode = i.location.zipCode ∧
                     o.location.country = i.location.country ∧
                     o.location.gpsCoordinates = i.location.gpsCoordinates ∧
                     o.location.otherDetails = i.location.otherDetails

example : Spec.pre { location := { name := "Research Lab", locationType := "room",
                                    streetAddress := "123 Research St", city := "Cityville",
                                    state := "State", zipCode := "12345", country := "USA",
                                    gpsCoordinates := "40.7128,74.0060", otherDetails := "Campus building" } } ∧
          Spec.post { location := { name := "Research Lab", locationType := "room",
                                    streetAddress := "123 Research St", city := "Cityville",
                                    state := "State", zipCode := "12345", country := "USA",
                                    gpsCoordinates := "40.7128,74.0060", otherDetails := "Campus building" } }
                    { location := { name := "Research Lab", locationType := "room",
                                    streetAddress := "123 Research St", city := "Cityville",
                                    state := "State", zipCode := "12345", country := "USA",
                                    gpsCoordinates := "40.7128,74.0060", otherDetails := "Campus building" } } := by
  unfold Spec; decide
