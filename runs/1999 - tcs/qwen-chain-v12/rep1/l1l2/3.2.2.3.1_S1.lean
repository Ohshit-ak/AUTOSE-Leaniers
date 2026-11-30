import ContractForge
open ContractForge

-- 3.2.2.3.1/S1: The TCS shall be capable of interfacing with the specified data terminal and issuing data link terminal commands required to establish, control, and maintain the data link with a selected AV. [SSS159] Data terminal control shall include, but is not limited to, antenna pointing control, transmitter control, and receiver control. [SSS160] The TCS shall be capable of automatically selecting the proper mode of operation for the selected data terminal. [SSS161] As a minimum the TCS LOS data terminal control modes shall include acquisition, autotrack, search, manual point, omni directional, as well as directional modes of operation, if applicable to the selected data link. [SSS162] The operator shall be able to manually override any automatic data terminal control mode selection if desired, except during Emission Control (EMCON) and Hazards of Electromagnetic Radiation to Ordnance (HERO) conditions. [SSS163] The TCS shall support a LOS data link and SATCOM data link capability. [SSS164] For shipboard operations, the TCS shall provide the capability to switch to a second LOS antenna, if a second antenna is available, when desired (e.g. the currently active antenna is masked by shipboard obstructions). [SSS116] The TCS shall provide the capability to switch to a SATellite COMmunication (SATCOM) antenna, if the selected AV has SATCOM capability, when desire (e.g. the AV proceeds beyond LOS range as well as when LOS is obstructed). [SSS117] The TCS shall provide an interactive display for the purpose of controlling the data link terminal. [SSS165]

-- L0 spec

structure Input where
  mode : String
  antenna : Option Nat
  avHasSatcom : Bool
  deriving DecidableEq, Repr

structure Output where
  mode : String
  antenna : Option Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mode ∈ ["acquisition", "autotrack", "search", "manual point", "omni directional", "directional"] ∨
                   (i.mode = "EMCON" ∧ i.antenna.isSome) ∨
                   (i.mode = "HERO" ∧ i.antenna.isSome) ∨
                   i.avHasSatcom
  post := fun i o => (o.mode = i.mode) ∧
                     (o.antenna = if i.mode = "omni directional" then none else i.antenna) ∧
                     (o.mode = "acquisition" → o.antenna = i.antenna) ∧
                     (o.mode = "autotrack" → o.antenna = i.antenna) ∧
                     (o.mode = "search" → o.antenna = i.antenna) ∧
                     (o.mode = "manual point" → o.antenna = i.antenna) ∧
                     (o.mode = "directional" → o.antenna = i.antenna) ∧
                     (o.mode = "EMCON" → o.antenna = i.antenna) ∧
                     (o.mode = "HERO" → o.antenna = i.antenna) ∧
                     (o.mode = "SATCOM" → o.antenna = i.antenna) ∧
                     (o.mode = "EMCON" ∨ o.mode = "HERO" ∨ o.mode = "SATCOM" → o.antenna = i.antenna)

example : Spec.pre { mode := "acquisition", antenna := some 1, avHasSatcom := false } ∧
          Spec.post { mode := "acquisition", antenna := some 1, avHasSatcom := false }
                    { mode := "acquisition", antenna := some 1 } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  antenna : Option Nat
  mode : String
  deriving DecidableEq, Repr

def ComputeAntennaContract : Contract Input Mid where
  pre  := fun i => i.mode ∈ ["acquisition", "autotrack", "search", "manual point", "omni directional", "directional"] ∨
                   (i.mode = "EMCON" ∧ i.antenna.isSome) ∨
                   (i.mode = "HERO" ∧ i.antenna.isSome) ∨
                   i.avHasSatcom
  post := fun i m => (m.antenna = if i.mode = "omni directional" then none else i.antenna) ∧ m.mode = i.mode

def ApplyModeContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.mode = m.mode) ∧
                     (o.antenna = if m.mode = "omni directional" then none else m.antenna) ∧
                     (m.mode = "acquisition" → o.antenna = m.antenna) ∧
                     (m.mode = "autotrack" → o.antenna = m.antenna) ∧
                     (m.mode = "search" → o.antenna = m.antenna) ∧
                     (m.mode = "manual point" → o.antenna = m.antenna) ∧
                     (m.mode = "directional" → o.antenna = m.antenna) ∧
                     (m.mode = "EMCON" → o.antenna = m.antenna) ∧
                     (m.mode = "HERO" → o.antenna = m.antenna) ∧
                     (m.mode = "SATCOM" → o.antenna = m.antenna) ∧
                     (m.mode = "EMCON" ∨ m.mode = "HERO" ∨ m.mode = "SATCOM" → o.antenna = m.antenna)


