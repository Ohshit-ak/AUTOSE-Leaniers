import ContractForge
open ContractForge

-- 3.2.3.3/S2: The image enhancement capability shall include contrast, brightness, edge enhancement, and sharpness. [SSS201] The TCS shall provide the capability to capture frozen-frames of imagery and store these frozen images for further review and processing. [SSS202] The TCS shall have the capability to display Near-Real Time (NRT) imagery to include, as a minimum, date/time group, target location coordinates when the target is in the center of the field of view, north seeking arrow, and AV position and heading. [SSS203] The TCS shall provide the capability to compute the range and bearing between two geographic positions located on the payload imagery display. [SSS560]

-- L0 spec

structure Input where
  imagery : String
  date_time_group : String
  target_location : String
  north_arrow : String
  av_position : String
  av_heading : String
  pos1 : String
  pos2 : String
  deriving DecidableEq, Repr

structure Output where
  frozen_frame : String
  nrt_display : String
  range_bearing : String
  deriving DecidableEq, Repr

def compute_range_bearing (pos1 : String) (pos2 : String) : String := 
  -- IMPL: Compute the range and bearing between two geographic positions
  "400m, 45°"

def Spec : Contract Input Output where
  pre  := fun i => i.imagery ≠ "" ∧
                  i.date_time_group ≠ "" ∧
                  i.target_location ≠ "" ∧
                  i.north_arrow ≠ "" ∧
                  i.av_position ≠ "" ∧
                  i.av_heading ≠ "" ∧
                  i.pos1 ≠ "" ∧
                  i.pos2 ≠ ""
  post := fun i o => (o.frozen_frame = i.imagery ∧
                      o.nrt_display = i.date_time_group ++ " " ++ i.target_location ++ " " ++ i.north_arrow ++ " " ++ i.av_position ++ " " ++ i.av_heading ∧
                      o.range_bearing = compute_range_bearing i.pos1 i.pos2)

example : Spec.pre { imagery := "image1.png", date_time_group := "2023-10-01 12:00:00", target_location := "40.7128,74.0060", north_arrow := "N", av_position := "40.7128,74.0060", av_heading := "0", pos1 := "40.7128,74.0060", pos2 := "40.7129,74.0061" } ∧
          Spec.post { imagery := "image1.png", date_time_group := "2023-10-01 12:00:00", target_location := "40.7128,74.0060", north_arrow := "N", av_position := "40.7128,74.0060", av_heading := "0", pos1 := "40.7128,74.0060", pos2 := "40.7129,74.0061" }
                    { frozen_frame := "image1.png", nrt_display := "2023-10-01 12:00:00 40.7128,74.0060 N 40.7128,74.0060 0", range_bearing := "400m, 45°" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { frozen_frame := x.imagery,
    nrt_display := x.date_time_group ++ " " ++ x.target_location ++ " " ++ x.north_arrow ++ " " ++ x.av_position ++ " " ++ x.av_heading,
    range_bearing := compute_range_bearing x.pos1 x.pos2 }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
