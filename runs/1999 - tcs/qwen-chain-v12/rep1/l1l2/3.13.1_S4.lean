import ContractForge
open ContractForge

-- 3.13.1/S4: The TCS shall facilitate Human-Computer Interfaces (HCIs) that support operation of all system modes, functions, and capabilities. [SSS461] The Human Computer Interface (HCI) shall be designed and implemented in accordance with the TCS HCI Specification, TCS 108.[SSS462] The HCI shall provide redundancy in all operations, so that the loss of any one HCI input device does not prohibit operation of any TCS function. [SSS463] The TCS shall provide the functionality to display all HCI elements on any available monitor on the TCS workstation. [SSS464] The TCS shall be capable of displaying a window within a window format to include, as a minimum, displaying a video window overlaid on a map screen as well as a map screen overlaid on a video screen. [SSS465] The TCS shall provide full complementary control operations from the keyset as well as the X/Y control device (e.g., trackball, mouse, joystick). [SSS466] The TCS shall provide access to the DII Style Manager so that pointing device characteristics can be modified. [SSS467] The shall provide the functionality to have a maximum delay time of 1 second from operator command to system acknowledgement and response.[SSS 559] The TCS shall provide a capability for porting an off-the-shelf, complex control joystick with multiple toggle and multi-position switches as part of the TCS hardware suite. [SSS468] The TCS shall use graphical representations to convey information, such as system status, C4I links, and AV-GDT links. [SSS469] The TCS shall provide for multi-level information display tailoring by the operator. [SSS470] The TCS shall provide automated TCS system information, control options, and logical and simple operator guidance and support for immediate and adaptive responding to crisis situations. [SSS471] The TCS shall provide maximum automated system software support to system status monitoring and alerting of the TCS operator when a preset system parameter goes under as well as over a set threshold. [SSS472] The TCS shall provide the necessary processing, display, and control capabilities to ensure dynamic situational awareness input to the TCS operator. [SSS473] The TCS shall minimize alphanumeric data display in favor of graphic, pictorial information display [SSS474] The TCS HCI shall provide unambiguous AV and payload control and status feedback indicators to ensure safe, efficient operations of two AVs and their payloads by a single TCS station. [SSS475] The TCS shall provide for a specific icon shape on a constant contrast background, as well as other visual information coding mechanisms, to cue the TCS operator regarding which UAVs are under his or her primary control. [SSS476] The TCS HCI shall provide the capability to select and amplify an object and point on a map as well as payload screen. [SSS477] The TCS HCI shall provide coarse and fine payload control capabilities directly on the payload screen. [SSS478] The TCS HCI shall display the SAR imaging swath on the map display. [SSS479] The TCS HCI shall provide the on-screen capability to select and efficiently move as well as reorient a previously defined SAR imaging swath. [SSS480] The TCS HCI shall provide the capability to lock onto and hold a coordinate point on the payload imagery window. [SSS481] The TCS HCI shall provide the capability to display operator definable "Lock Out" zones around waypoints, Launch and Recovery Point (LRP), as well as any selected point on the AV flight path. [SSS482] The TCS HCI shall provide for a rapid means to cancel aural warnings. [SSS484] The TCS HCI shall provide for separation, grouping, and visual coding of multiple categories of alerts, to include Warnings, Cautions, and Advisories. [SSS485] The TCS HCI shall provide for visual Warnings, Cautions, and Advisories to be displayed at or near the center of the field of view, i.e., within a 30o cone, of all monitors in a TCS system. [SSS486] For AV safety as well as mission-critical Warnings, the TCS HCI shall provide a default selection as well as an override option, along with a selection of adaptive responses, and the minimum information necessary to assist the operator in responding quickly and adaptively to the emergency. [SSS487] The TCS HCI shall provide for on-screen information to include, as a minimum, overlays, headers, cursors, alphanumeric annotation, waypoints, crosshairs, designed to be visible against the complete spectrum of map and payload video backgrounds. [SSS488] The TCS HCI shall provide continuously-available, on-screen control functions for time and missioncritical operations, to include as a minimum print, freeze, declassification, mark VCR, declutter, cease RF transmission. [SSS489] The TCS HCI shall provide for the capability to automatically designate target locations from the payload screen onto the map screen. [SSS490]

-- L0 spec

structure Input where
  mode : String
  function : String
  capability : String
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  mode : String
  function : String
  capability : String
  deriving DecidableEq, Repr

-- IMPL: The TCS shall facilitate Human-Computer Interfaces (HCIs) that support operation of all system modes, functions, and capabilities.
def Spec : Contract Input Output where
  pre  := fun i => i.mode ≠ "" ∧ i.function ≠ "" ∧ i.capability ≠ ""
  post := fun i o => o.elapsedMicros ≤ 1000000 ∧
                     (o.mode = i.mode ∧ o.function = i.function ∧ o.capability = i.capability) ∧
                     (o.elapsedMicros = 0 → i.mode = "" ∨ i.function = "" ∨ i.capability = "") ∧
                     (o.elapsedMicros > 0 →
                       o.mode ≠ "" ∧ o.function ≠ "" ∧ o.capability ≠ "" ∧
                       o.elapsedMicros ≤ 1000000)

example : Spec.pre { mode := "mode1", function := "function1", capability := "cap1" } ∧
          Spec.post { mode := "mode1", function := "function1", capability := "cap1" }
                    { elapsedMicros := 950000, mode := "mode1", function := "function1", capability := "cap1" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { elapsedMicros := if x.mode = "" ∨ x.function = "" ∨ x.capability = "" then 0 else 1000000,
    mode := x.mode,
    function := x.function,
    capability := x.capability }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
