import ContractForge
open ContractForge

-- 3.2.1.1.1/S2: A de-clutter capability shall be provided that allows the operator to display only a selected number of the most significant threats. [SSS063] The TCS shall provide the capability to modify the maximum number of threats displayed, when de-clutter is selected. [SSS064] The TCS shall provide the capability to display waypoint data in alphanumeric format. [SSS552] The TCS shall have the capability to load a map onto the display, to zoom in and out, to scroll, to print, and to clear a map on the map display. [SSS095] The TCS shall provide the operator with a clearly indicated map scale. [SSS535] Upon operator request, the following icons shall be displayed on the map display (when the coordinates reside on the displayed portion of the map).

-- L0 spec

structure Input where
  maxThreats : Nat
  deClutter  : Bool
  waypointDataFormat : String
  mapData    : List String
  scale      : String
  icons      : List String
  deriving DecidableEq, Repr

structure Output where
  maxThreats : Nat
  deClutter  : Bool
  waypointDataFormat : String
  mapData    : List String
  scale      : String
  icons      : List String
  displayedMap : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.deClutter = true
  post := fun i o =>
    o.maxThreats = i.maxThreats ∧
    o.deClutter = i.deClutter ∧
    o.waypointDataFormat = i.waypointDataFormat ∧
    o.scale = i.scale ∧
    o.icons = i.icons ∧
    o.displayedMap.length ≤ i.maxThreats ∧
    (∀ it ∈ o.displayedMap, it ∈ i.mapData ∧
      (i.icons = [] ∨ ∃ ic ∈ i.icons, ic = it)) ∧
    (o.displayedMap.length = 0 ↔ i.mapData = [])

example : Spec.pre { maxThreats := 5, deClutter := true, waypointDataFormat := "alphanumeric", mapData := [], scale := "1:10000", icons := ["icon1", "icon2"] } ∧ Spec.post { maxThreats := 5, deClutter := true, waypointDataFormat := "alphanumeric", mapData := [], scale := "1:10000", icons := ["icon1", "icon2"] } { maxThreats := 5, deClutter := true, waypointDataFormat := "alphanumeric", mapData := ["A1", "A2", "A3", "A4", "A5"], scale := "1:10000", icons := ["icon1", "icon2"], displayedMap := [] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { maxThreats := x.maxThreats,
    deClutter := x.deClutter,
    waypointDataFormat := x.waypointDataFormat,
    mapData := x.mapData,
    scale := x.scale,
    icons := x.icons,
    displayedMap := if x.mapData = [] then [] else (x.mapData.filter (fun it => decide (it ∈ x.mapData ∧
      (x.icons = [] ∨ ∃ ic ∈ x.icons, ic = it)))).take x.maxThreats }
