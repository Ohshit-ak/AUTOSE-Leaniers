import ContractForge
open ContractForge

-- 2.2.3.1/S1: Travel history data should include information such as the method of transportation (e.g. bus, plane, boat, car), flight number, departure and arrival dates and times, and the origination and destination locations (city, state, and country).
-- compiles: True · rejects_bad_example: None · checked: True

structure Transport where
  method   : String
  flightNo : Option String
  departureDate : String
  arrivalDate : String
  departureTime : String
  arrivalTime : String
  origination : String
  destination : String
  deriving DecidableEq, Repr

structure Input where
  transport : Transport
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    (i.transport.method ≠ "" ∧
     i.transport.flightNo.isSome ∧
     i.transport.departureDate ≠ "" ∧
     i.transport.arrivalDate ≠ "" ∧
     i.transport.departureTime ≠ "" ∧
     i.transport.arrivalTime ≠ "" ∧
     i.transport.origination ≠ "" ∧
     i.transport.destination ≠ "")

example : Spec.pre { transport := { method := "plane", flightNo := some "ABC123", departureDate := "2023-10-01", arrivalDate := "2023-10-02", departureTime := "10:00", arrivalTime := "12:00", origination := "New York, NY, USA", destination := "Los Angeles, CA, USA" } } ∧
          Spec.post { transport := { method := "plane", flightNo := some "ABC123", departureDate := "2023-10-01", arrivalDate := "2023-10-02", departureTime := "10:00", arrivalTime := "12:00", origination := "New York, NY, USA", destination := "Los Angeles, CA, USA" } }
                    { valid := true } := by
  unfold Spec; decide
