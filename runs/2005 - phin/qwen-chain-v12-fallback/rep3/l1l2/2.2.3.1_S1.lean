import ContractForge
open ContractForge

-- 2.2.3.1/S1: Travel history data should include information such as the method of transportation (e.g. bus, plane, boat, car), flight number, departure and arrival dates and times, and the origination and destination locations (city, state, and country).

-- L0 spec

structure Transport where
  method   : String
  flight   : Option String
  date     : String
  time     : String
  orig     : String
  dest     : String
  deriving DecidableEq, Repr

structure TravelHistory where
  transports : List Transport
  origCity   : String
  origState  : String
  origCountry: String
  destCity   : String
  destState  : String
  destCountry: String
  deriving DecidableEq, Repr

structure Input where
  transports : List Transport
  origCity   : String
  origState  : String
  origCountry: String
  destCity   : String
  destState  : String
  destCountry: String
  deriving DecidableEq, Repr

structure Output where
  transports : List Transport
  origCity   : String
  origState  : String
  origCountry: String
  destCity   : String
  destState  : String
  destCountry: String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.origCity ≠ "" ∧ i.origState ≠ "" ∧ i.origCountry ≠ "" ∧
                  i.destCity ≠ "" ∧ i.destState ≠ "" ∧ i.destCountry ≠ ""
  post := fun i o => o.transports = i.transports ∧
                     (o.origCity = i.origCity ↔ i.transports.Nodup) ∧
                     (o.origState = i.origState ↔ i.transports.Nodup) ∧
                     (o.origCountry = i.origCountry ↔ i.transports.Nodup) ∧
                     (o.destCity = i.destCity ↔ i.transports.Nodup) ∧
                     (o.destState = i.destState ↔ i.transports.Nodup) ∧
                     (o.destCountry = i.destCountry ↔ i.transports.Nodup)

example : Spec.pre { transports := [{ method := "plane", flight := some "ABC123",
                                       date := "2023-10-01", time := "10:00", orig := "New York, NY, USA",
                                       dest := "Los Angeles, CA, USA" }],
                     origCity := "New York, NY, USA", origState := "NY", origCountry := "USA",
                     destCity := "Los Angeles, CA, USA", destState := "CA", destCountry := "USA" } ∧
          Spec.post { transports := [{ method := "plane", flight := some "ABC123",
                                       date := "2023-10-01", time := "10:00", orig := "New York, NY, USA",
                                       dest := "Los Angeles, CA, USA" }],
                      origCity := "New York, NY, USA", origState := "NY", origCountry := "USA",
                      destCity := "Los Angeles, CA, USA", destState := "CA", destCountry := "USA" }
                    { transports := [{ method := "plane", flight := some "ABC123",
                                       date := "2023-10-01", time := "10:00", orig := "New York, NY, USA",
                                       dest := "Los Angeles, CA, USA" }],
                      origCity := "New York, NY, USA", origState := "NY", origCountry := "USA",
                      destCity := "Los Angeles, CA, USA", destState := "CA", destCountry := "USA" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { transports := x.transports,
    origCity := if x.transports.Nodup then x.origCity else x.origCity,
    origState := if x.transports.Nodup then x.origState else x.origState,
    origCountry := if x.transports.Nodup then x.origCountry else x.origCountry,
    destCity := if x.transports.Nodup then x.destCity else x.destCity,
    destState := if x.transports.Nodup then x.destState else x.destState,
    destCountry := if x.transports.Nodup then x.destCountry else x.destCountry }
