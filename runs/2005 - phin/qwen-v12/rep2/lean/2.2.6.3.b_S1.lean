import ContractForge
open ContractForge

-- 2.2.6.3.b/S1: Environmental sample data should include information about the collection method, location (geocoded if possible) from which the sample was taken, source (e.g., rain or well for water, radiation release, asbestos, chair or desk in a specified location), nature of the sample (e.g., soil, water, air), quality control data, collection begin and end date and time for air samples, and original volume and volume of concentrate tested for water samples.
-- compiles: True · rejects_bad_example: False · checked: False

structure CollectionMethod where
  method : String
  deriving DecidableEq, Repr

structure Location where
  geocode : Option String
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
  testedVolume     : Nat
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
  testedVolume     : Nat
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
  testedVolume     : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.collectionMethod.method ≠ "" ∧
                   i.location.geocode.isNone ∧
                   i.source.type ≠ "" ∧
                   i.nature ≠ "" ∧
                   i.qualityControl ≠ "" ∧
                   i.beginDateTime ≠ "" ∧
                   i.endDateTime ≠ "" ∧
                   0 < i.originalVolume ∧
                   0 < i.testedVolume
  post := fun i o => o.collectionMethod = i.collectionMethod ∧
                     o.location = i.location ∧
                     o.source = i.source ∧
                     o.nature = i.nature ∧
                     o.qualityControl = i.qualityControl ∧
                     o.beginDateTime = i.beginDateTime ∧
                     o.endDateTime = i.endDateTime ∧
                     o.originalVolume = i.originalVolume ∧
                     o.testedVolume = i.testedVolume

example : Spec.pre { collectionMethod := { method := "swab" },
                     location := { geocode := none },
                     source := { type := "rain" },
                     nature := "soil",
                     qualityControl := "pass",
                     beginDateTime := "2023-01-01 00:00:00",
                     endDateTime := "2023-01-01 01:00:00",
                     originalVolume := 100,
                     testedVolume := 50 } ∧
          Spec.post { collectionMethod := { method := "swab" },
                      location := { geocode := none },
                      source := { type := "rain" },
                      nature := "soil",
                      qualityControl := "pass",
                      beginDateTime := "2023-01-01 00:00:00",
                      endDateTime := "2023-01-01 01:00:00",
                      originalVolume := 100,
                      testedVolume := 50 }
                    { collectionMethod := { method := "swab" },
                      location := { geocode := none },
                      source := { type := "rain" },
                      nature := "soil",
                      qualityControl := "pass",
                      beginDateTime := "2023-01-01 00:00:00",
                      endDateTime := "2023-01-01 01:00:00",
                      originalVolume := 100,
                      testedVolume := 50 } := by
  unfold Spec; decide
