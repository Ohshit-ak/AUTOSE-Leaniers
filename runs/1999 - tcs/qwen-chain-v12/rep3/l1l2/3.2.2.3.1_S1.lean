import ContractForge
open ContractForge

-- 3.2.2.3.1/S1: The TCS shall be capable of interfacing with the specified data terminal and issuing data link terminal commands required to establish, control, and maintain the data link with a selected AV. [SSS159] Data terminal control shall include, but is not limited to, antenna pointing control, transmitter control, and receiver control. [SSS160] The TCS shall be capable of automatically selecting the proper mode of operation for the selected data terminal. [SSS161] As a minimum the TCS LOS data terminal control modes shall include acquisition, autotrack, search, manual point, omni directional, as well as directional modes of operation, if applicable to the selected data link. [SSS162] The operator shall be able to manually override any automatic data terminal control mode selection if desired, except during Emission Control (EMCON) and Hazards of Electromagnetic Radiation to Ordnance (HERO) conditions. [SSS163] The TCS shall support a LOS data link and SATCOM data link capability. [SSS164] For shipboard operations, the TCS shall provide the capability to switch to a second LOS antenna, if a second antenna is available, when desired (e.g. the currently active antenna is masked by shipboard obstructions). [SSS116] The TCS shall provide the capability to switch to a SATellite COMmunication (SATCOM) antenna, if the selected AV has SATCOM capability, when desire (e.g. the AV proceeds beyond LOS range as well as when LOS is obstructed). [SSS117] The TCS shall provide an interactive display for the purpose of controlling the data link terminal. [SSS165]

-- L0 spec

structure Input where
  selectedAV : String
  dataLinkMode : String
  antenna : String
  satcom : Bool
  deriving DecidableEq, Repr

structure Output where
  dataLinkMode : String
  antenna : String
  satcom : Bool
  display : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selectedAV ≠ "" ∧
                   (i.dataLinkMode = "acquisition" ∨
                    i.dataLinkMode = "autotrack" ∨
                    i.dataLinkMode = "search" ∨
                    i.dataLinkMode = "manual point" ∨
                    i.dataLinkMode = "omni directional" ∨
                    i.dataLinkMode = "directional" ∨
                    i.dataLinkMode = "EMCON" ∨
                    i.dataLinkMode = "HERO")
  post := fun i o => (o.dataLinkMode = i.dataLinkMode ∧
                      o.antenna = i.antenna ∧
                      o.satcom = i.satcom) ∧
                    (i.satcom = true → o.display = "Switch to SATCOM antenna" ∨
                     o.display = "Use current antenna") ∧
                    (i.satcom = false → o.display = "Use current antenna") ∧
                    (i.antenna = "second LOS" → o.display = "Switch to second LOS antenna") ∧
                    (i.antenna = "LOS" → o.display = "Use current antenna") ∧
                    (i.antenna = "SATCOM" → o.display = "Use current antenna") ∧
                    (i.dataLinkMode = "EMCON" ∨ i.dataLinkMode = "HERO" → o.display = "Override automatic selection")

example : Spec.pre { selectedAV := "AV1", dataLinkMode := "search", antenna := "LOS", satcom := false } ∧
          Spec.post { selectedAV := "AV1", dataLinkMode := "search", antenna := "LOS", satcom := false }
                    { dataLinkMode := "search", antenna := "LOS", satcom := false, display := "Use current antenna" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { dataLinkMode := x.dataLinkMode,
    antenna := x.antenna,
    satcom := x.satcom,
    display := if x.satcom = false then "Use current antenna" else if x.antenna = "second LOS" then "Switch to second LOS antenna" else if x.antenna = "LOS" then "Use current antenna" else if x.antenna = "SATCOM" then "Use current antenna" else if x.dataLinkMode = "EMCON" ∨ x.dataLinkMode = "HERO" then "Override automatic selection" else "Switch to SATCOM antenna" }
