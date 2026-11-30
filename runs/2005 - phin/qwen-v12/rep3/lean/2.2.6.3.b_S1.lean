import ContractForge
open ContractForge

-- 2.2.6.3.b/S1: Environmental sample data should include information about the collection method, location (geocoded if possible) from which the sample was taken, source (e.g., rain or well for water, radiation release, asbestos, chair or desk in a specified location), nature of the sample (e.g., soil, water, air), quality control data, collection begin and end date and time for air samples, and original volume and volume of concentrate tested for water samples.
-- compiles: False · rejects_bad_example: None · checked: False

structure CollectionMethod where
  method : String
  deriving DecidableEq, Repr

structure Location where
  geocode : Option String
  deriving DecidableEq, Repr

structure Source where
  kind : String
  deriving DecidableEq, Repr

structure Sample where
  nature : String
  deriving DecidableEq, Repr

structure QualityControl where
  data : String
  deriving DecidableEq, Repr

structure AirSample where
  beginDateTime : String
  endDateTime   : String
  deriving DecidableEq, Repr

structure WaterSample where
  originalVolume : Nat
  concentrateVolume : Nat
  deriving DecidableEq, Repr

structure Input where
  collectionMethod : CollectionMethod
  location        : Location
  source          : Source
  sampleNature    : Sample
  qualityControl  : QualityControl
  airSample       : Option AirSample
  waterSample     : Option WaterSample
  deriving DecidableEq, Repr

structure Output where
  collectionMethod : String
  location         : String
  source           : String
  sampleNature     : String
  qualityControl   : String
  airSample        : Option String
  waterSample      : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => 
    o.collectionMethod = i.collectionMethod.method ∧
    o.location = match i.location.geocode with
      | some g => g
      | none  => "Not geocoded"
    ∧
    o.source = i.source.kind ∧
    o.sampleNature = i.sampleNature.nature ∧
    o.qualityControl = i.qualityControl.data ∧
    match i.airSample with
    | some s => o.airSample = some s.beginDateTime
    | none   => o.airSample = none
    ∧
    match i.waterSample with
    | some s => o.waterSample = some (s.originalVolume, s.concentrateVolume)
    | none   => o.waterSample = none

example : Spec.pre { collectionMethod := { method := "swab" },
                     location := { geocode := some "1234567890" },
                     source := { kind := "rain" },
                     sampleNature := { nature := "water" },
                     qualityControl := { data := "passed" },
                     airSample := none,
                     waterSample := some { originalVolume := 100, concentrateVolume := 50 } } ∧
          Spec.post { collectionMethod := "swab",
                      location := "1234567890",
                      source := "rain",
                      sampleNature := "water",
                      qualityControl := "passed",
                      airSample := none,
                      waterSample := some (100, 50) } := by
  unfold Spec; decide
