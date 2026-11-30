import ContractForge
open ContractForge

-- 2.2.6.3.b/S1: Environmental sample data should include information about the collection method, location (geocoded if possible) from which the sample was taken, source (e.g., rain or well for water, radiation release, asbestos, chair or desk in a specified location), nature of the sample (e.g., soil, water, air), quality control data, collection begin and end date and time for air samples, and original volume and volume of concentrate tested for water samples.
-- compiles: True · rejects_bad_example: True · checked: True

structure CollectionMethod where
  name : String
  deriving DecidableEq, Repr

structure Location where
  geoCode : Option String
  deriving DecidableEq, Repr

structure Source where
  type : String
  deriving DecidableEq, Repr

structure Sample where
  collectionMethod : CollectionMethod
  location         : Location
  source           : Source
  nature           : String
  qualityControl   : String
  beginDateTime    : String
  endDateTime      : String
  originalVolume   : Nat
  concentrateVolume : Nat
  deriving DecidableEq, Repr

structure Input where
  collectionMethod : CollectionMethod
  location         : Location
  source           : Source
  nature           : String
  qualityControl   : String
  beginDateTime    : String
  endDateTime      : String
  originalVolume   : Nat
  concentrateVolume : Nat
  deriving DecidableEq, Repr

structure Output where
  collectionMethod : CollectionMethod
  location         : Location
  source           : Source
  nature           : String
  qualityControl   : String
  beginDateTime    : String
  endDateTime      : String
  originalVolume   : Nat
  concentrateVolume : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => i.collectionMethod = o.collectionMethod ∧
                     i.location = o.location ∧
                     i.source = o.source ∧
                     i.nature = o.nature ∧
                     i.qualityControl = o.qualityControl ∧
                     i.beginDateTime = o.beginDateTime ∧
                     i.endDateTime = o.endDateTime ∧
                     i.originalVolume = o.originalVolume ∧
                     i.concentrateVolume = o.concentrateVolume

example : Spec.pre { collectionMethod := { name := "swab" },
                     location := { geoCode := some "40.7128,-74.0060" },
                     source := { type := "well" },
                     nature := "water",
                     qualityControl := "passed",
                     beginDateTime := "2023-01-01T00:00:00",
                     endDateTime := "2023-01-01T01:00:00",
                     originalVolume := 1000,
                     concentrateVolume := 500 } ∧
          Spec.post { collectionMethod := { name := "swab" },
                      location := { geoCode := some "40.7128,-74.0060" },
                      source := { type := "well" },
                      nature := "water",
                      qualityControl := "passed",
                      beginDateTime := "2023-01-01T00:00:00",
                      endDateTime := "2023-01-01T01:00:00",
                      originalVolume := 1000,
                      concentrateVolume := 500 }
                    { collectionMethod := { name := "swab" },
                      location := { geoCode := some "40.7128,-74.0060" },
                      source := { type := "well" },
                      nature := "water",
                      qualityControl := "passed",
                      beginDateTime := "2023-01-01T00:00:00",
                      endDateTime := "2023-01-01T01:00:00",
                      originalVolume := 1000,
                      concentrateVolume := 500 } := by
  unfold Spec; decide
