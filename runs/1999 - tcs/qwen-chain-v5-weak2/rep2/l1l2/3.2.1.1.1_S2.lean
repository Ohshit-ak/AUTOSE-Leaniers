import ContractForge
open ContractForge

-- 3.2.1.1.1/S2: A de-clutter capability shall be provided that allows the operator to display only a selected number of the most significant threats. [SSS063] The TCS shall provide the capability to modify the maximum number of threats displayed, when de-clutter is selected. [SSS064] The TCS shall provide the capability to display waypoint data in alphanumeric format. [SSS552] The TCS shall have the capability to load a map onto the display, to zoom in and out, to scroll, to print, and to clear a map on the map display. [SSS095] The TCS shall provide the operator with a clearly indicated map scale. [SSS535] Upon operator request, the following icons shall be displayed on the map display (when the coordinates reside on the displayed portion of the map).

-- L0 spec

structure Input where
  maxThreats : Nat
  threats    : List String
  waypoints  : List String
  mapData    : List String
  scale      : String
  deriving DecidableEq, Repr

structure Output where
  maxThreats : Nat
  threats    : List String
  waypoints  : List String
  mapData    : List String
  scale      : String
  icons      : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.maxThreats > 0
  post := fun i o => o.maxThreats = i.maxThreats ∧
                     o.threats.length ≤ i.maxThreats ∧
                     o.waypoints = i.waypoints ∧
                     o.mapData = i.mapData ∧
                     o.scale = i.scale ∧
                     (o.icons = [] ↔ o.threats.length = i.maxThreats)

example : Spec.pre { maxThreats := 5, threats := ["A", "B", "C", "D", "E", "F"], waypoints := ["W1", "W2"], mapData := ["MD1", "MD2"], scale := "1:10000" } ∧
          Spec.post { maxThreats := 5, threats := ["A", "B", "C", "D", "E", "F"], waypoints := ["W1", "W2"], mapData := ["MD1", "MD2"], scale := "1:10000" }
                    { maxThreats := 5, threats := ["A", "B", "C", "D", "E"], waypoints := ["W1", "W2"], mapData := ["MD1", "MD2"], scale := "1:10000", icons := [] } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=True)

structure Mid where
  threats    : List String
  maxThreats : Nat
  waypoints  : List String
  scale      : String
  mapData    : List String
  deriving DecidableEq, Repr

def ComputeThreatsContract : Contract Input Mid where
  pre  := fun i => i.maxThreats > 0
  post := fun i m => (m.maxThreats = i.maxThreats ∧ m.threats.length ≤ i.maxThreats) ∧
                     m.waypoints = i.waypoints ∧
                     m.scale = i.scale ∧
                     m.mapData = i.mapData

def ProcessIconsContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => o.maxThreats = m.maxThreats ∧
                     o.threats = m.threats ∧
                     o.waypoints = m.waypoints ∧
                     o.mapData = m.mapData ∧
                     o.scale = m.scale ∧
                     (o.icons = [] ↔ m.threats.length = m.maxThreats)

theorem po1 : Contract.Compatible ComputeThreatsContract ProcessIconsContract := by
  discharge_po1 [ComputeThreatsContract, ProcessIconsContract, Spec]

theorem po2 : Contract.Refines (ComputeThreatsContract.seq ProcessIconsContract) Spec := by
  discharge_po2 [ComputeThreatsContract, ProcessIconsContract, Spec]

-- L2 ComputeThreatsContract (success=True)

def ComputeThreatsContractImpl (x : Input) : Mid :=
  { threats := x.threats.take x.maxThreats,
    maxThreats := x.maxThreats,
    waypoints := x.waypoints,
    scale := x.scale,
    mapData := x.mapData }

theorem ComputeThreatsContractImpl_ok : ComputeThreatsContract.Satisfies ComputeThreatsContractImpl := by
  discharge_po3 [ComputeThreatsContract, ComputeThreatsContractImpl]

-- L2 ProcessIconsContract (success=False)

def ProcessIconsContractImpl (x : Mid) : Output :=
  { maxThreats := x.maxThreats,
    threats := x.threats,
    waypoints := x.waypoints,
    mapData := x.mapData,
    scale := x.scale,
    icons := if x.threats.length = x.maxThreats then [] else x.threats }
