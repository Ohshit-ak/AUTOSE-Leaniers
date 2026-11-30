import ContractForge
open ContractForge

-- 3.2.1.1.1/S2: A de-clutter capability shall be provided that allows the operator to display only a selected number of the most significant threats. [SSS063] The TCS shall provide the capability to modify the maximum number of threats displayed, when de-clutter is selected. [SSS064] The TCS shall provide the capability to display waypoint data in alphanumeric format. [SSS552] The TCS shall have the capability to load a map onto the display, to zoom in and out, to scroll, to print, and to clear a map on the map display. [SSS095] The TCS shall provide the operator with a clearly indicated map scale. [SSS535] Upon operator request, the following icons shall be displayed on the map display (when the coordinates reside on the displayed portion of the map).
-- compiles: True · rejects_bad_example: None · checked: False

structure MapData where
  threats : List String
  waypoints : List String
  scale : String
  map : String
  deriving DecidableEq, Repr

structure Input where
  maxThreats : Nat
  deClutter : Bool
  waypointFormat : Bool
  mapData : MapData
  icons : List String
  deriving DecidableEq, Repr

structure Output where
  maxThreats : Nat
  deClutter : Bool
  waypointFormat : Bool
  mapData : MapData
  icons : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mapData.map ≠ "" ∧ i.mapData.scale ≠ ""
  post := fun i o =>
    o.maxThreats = i.maxThreats ∧
    o.deClutter = i.deClutter ∧
    o.waypointFormat = i.waypointFormat ∧
    (o.icons.length = 0 ↔ i.icons.length = 0) ∧
    (o.icons.length > 0 →
      ∀ it ∈ o.icons, it ∈ i.icons) ∧
    (o.mapData.threats.length ≤ i.maxThreats ↔ i.deClutter) ∧
    (o.mapData.waypoints.length = i.mapData.waypoints.length) ∧
    (o.mapData.scale = i.mapData.scale) ∧
    (o.mapData.map = i.mapData.map)

example : Spec.pre { maxThreats := 10, deClutter := true, waypointFormat := false,
                     mapData := { threats := ["Threat1", "Threat2"], waypoints := ["Waypoint1", "Waypoint2"],
                                  scale := "1:10000", map := "Map1" },
                     icons := [] } ∧
          Spec.post { maxThreats := 10, deClutter := true, waypointFormat := false,
                      mapData := { threats := ["Threat1"], waypoints := ["Waypoint1"], scale := "1:10000", map := "Map1" },
                      icons := [] }
                    { maxThreats := 10, deClutter := true, waypointFormat := false,
                      mapData := { threats := ["Threat1"], waypoints := ["Waypoint1"], scale := "1:10000", map := "Map1" },
                      icons := [] } := by
  unfold Spec; decide
