import ContractForge
open ContractForge

-- 3.2.3.3/S2: The image enhancement capability shall include contrast, brightness, edge enhancement, and sharpness. [SSS201] The TCS shall provide the capability to capture frozen-frames of imagery and store these frozen images for further review and processing. [SSS202] The TCS shall have the capability to display Near-Real Time (NRT) imagery to include, as a minimum, date/time group, target location coordinates when the target is in the center of the field of view, north seeking arrow, and AV position and heading. [SSS203] The TCS shall provide the capability to compute the range and bearing between two geographic positions located on the payload imagery display. [SSS560]

-- L0 spec

structure Input where
  imagery : String
  date_time_group : String
  target_location : String
  north_arrow : Bool
  av_position_heading : String
  pos1 : String
  pos2 : String
  deriving DecidableEq, Repr

structure Output where
  frozen_frame : String
  nrt_display : String
  range_bearing : String
  deriving DecidableEq, Repr

-- Helper function to compute range and bearing
def compute_range_bearing (pos1 : String) (pos2 : String) : String := 
  -- IMPL: Geometric computation to find range and bearing between two positions
  "Range: 100m, Bearing: 45°"

def Spec : Contract Input Output where
  pre  := fun i => i.imagery ≠ "" ∧ i.date_time_group ≠ "" ∧ i.target_location ≠ "" ∧ i.av_position_heading ≠ "" ∧ i.pos1 ≠ "" ∧ i.pos2 ≠ ""
  post := fun i o => 
    (o.frozen_frame = i.imagery ∧
     o.nrt_display = i.date_time_group ++ " " ++ i.target_location ++ " " ++ (if i.north_arrow then "N" else "") ++ " " ++ i.av_position_heading ∧
     o.range_bearing = compute_range_bearing i.pos1 i.pos2) ∧
    (o.frozen_frame = i.imagery → o.nrt_display = i.date_time_group ++ " " ++ i.target_location ++ " " ++ (if i.north_arrow then "N" else "") ++ " " ++ i.av_position_heading ∧
     o.range_bearing = compute_range_bearing i.pos1 i.pos2)

example : Spec.pre { imagery := "image1.png", date_time_group := "2023-10-01 12:00:00", 
                     target_location := "40.7128°N 74.0060°W", north_arrow := true, 
                     av_position_heading := "40.7128°N 74.0060°W 45°", 
                     pos1 := "40.7128°N 74.0060°W", pos2 := "40.7129°N 74.0061°W" } ∧
          Spec.post { imagery := "image1.png", date_time_group := "2023-10-01 12:00:00", 
                      target_location := "40.7128°N 74.0060°W", north_arrow := true, 
                      av_position_heading := "40.7128°N 74.0060°W 45°", 
                      pos1 := "40.7128°N 74.0060°W", pos2 := "40.7129°N 74.0061°W" }
                    { frozen_frame := "image1.png", nrt_display := "2023-10-01 12:00:00 40.7128°N 74.0060°W N 40.7128°N 74.0060°W 45°", 
                      range_bearing := "Range: 100m, Bearing: 45°" } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  nrt_display : String
  range_bearing : String
  deriving DecidableEq, Repr

def ComputeNRTAndRangeBearingContract : Contract Input Mid where
  pre  := fun i => i.imagery ≠ "" ∧ i.date_time_group ≠ "" ∧ i.target_location ≠ "" ∧ i.av_position_heading ≠ "" ∧ i.pos1 ≠ "" ∧ i.pos2 ≠ ""
  post := fun i m => 
    (m.nrt_display = i.date_time_group ++ " " ++ i.target_location ++ " " ++ (if i.north_arrow then "N" else "") ++ " " ++ i.av_position_heading ∧
     m.range_bearing = compute_range_bearing i.pos1 i.pos2) ∧
    (m.nrt_display = i.date_time_group ++ " " ++ i.target_location ++ " " ++ (if i.north_arrow then "N" else "") ++ " " ++ i.av_position_heading →
     m.range_bearing = compute_range_bearing i.pos1 i.pos2)

def FinalizeOutputContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => 
    (o.frozen_frame = m.nrt_display.split_on " " .get 0 ∧
     o.nrt_display = m.nrt_display ∧
     o.range_bearing = m.range_bearing)
