import ContractForge
open ContractForge

-- 3.2.1.1/S1: The Flight Route Plan, as a minimum, shall include AV flight path information, Loss of Link plan, AV VCR control tasking (if applicable to the selected AV), and data link control information. [SSS079] The TCS shall allow the operator to define the desired AV route in waypoint format [SSS551], and shall provide the capability to include up to 500 waypoints in each flight route plan. [SSS080] The TCS shall provide the capability to display mission waypoints and flight path graphically. [SSS081] The TCS shall provide the capability to enter waypoint data in alphanumeric format. [SSS082] The TCS flight route planner shall include, as a minimum, the following flight planning tools:
-- compiles: False · rejects_bad_example: None · checked: False

structure Waypoint where
  name   : String
  lat    : Nat  -- latitude in degrees
  lon    : Nat  -- longitude in degrees
  alt    : Nat  -- altitude in meters
  deriving DecidableEq, Repr

structure FlightRoutePlan where
  avPathInfo    : Bool
  lossOfLinkPlan: Bool
  vcrControl    : Bool
  dataLinkCtrl  : Bool
  waypoints     : List Waypoint
  deriving DecidableEq, Repr

structure Input where
  avPathInfo    : Bool
  lossOfLinkPlan: Bool
  vcrControl    : Bool
  dataLinkCtrl  : Bool
  waypoints     : List Waypoint
  numWaypoints  : Nat
  deriving DecidableEq, Repr

structure Output where
  avPathInfo    : Bool
  lossOfLinkPlan: Bool
  vcrControl    : Bool
  dataLinkCtrl  : Bool
  waypoints     : List Waypoint
  numWaypoints  : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.numWaypoints ≤ 500
  post := fun i o => (o.avPathInfo ↔ i.avPathInfo) ∧
                     (o.lossOfLinkPlan ↔ i.lossOfLinkPlan) ∧
                     (o.vcrControl ↔ i.vcrControl) ∧
                     (o.dataLinkCtrl ↔ i.dataLinkCtrl) ∧
                     (o.waypoints.length = i.waypoints.length) ∧
                     (o.numWaypoints = i.numWaypoints) ∧
                     (∀ wp ∈ o.waypoints, wp ∈ i.waypoints)

example : Spec.pre { avPathInfo := true, lossOfLinkPlan := true, vcrControl := false, dataLinkCtrl := true, waypoints := [{ name := "WP1", lat := 40, lon := -74, alt := 100 }], numWaypoints := 1 } ∧
          Spec.post { avPathInfo := true, lossOfLinkPlan := true, vcrControl := false, dataLinkCtrl := true, waypoints := [{ name := "WP1", lat := 40, lon := -74, alt := 100 }], numWaypoints := 1 }
                    { avPathInfo := true, lossOfLinkPlan := true, vcrControl := false, dataLinkCtrl := true, waypoints := [{ name := "WP1", lat := 40, lon := -74, alt := 100 }], numWaypoints := 1 } := by
  unfold Spec; decide
