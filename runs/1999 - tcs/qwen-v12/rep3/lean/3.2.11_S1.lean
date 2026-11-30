import ContractForge
open ContractForge

-- 3.2.11/S1: The TCS shall allow authorized operators to install software upgrades via CD-ROM as well as other media storage devices. [SSS276] The TCS shall restrict operator access to this capability via password protection. [SSS277] The TCS shall provide the capability for Authorized Operators to modify all TCS programmable parameters. [SSS278] As a minimum, the TCS shall restrict Operator access to this capability via password protection. [SSS279] The TCS shall be capable of importing National Imagery Mapping Agency (NIMA) Digital Terrain Elevation Data (DTED), Digital Feature Analysis Data (DFAD), Arc Digitized Raster Graphic and scanned hard copy maps, via compact disk. [SSS280] The TCS shall be capable of importing map information via operator procedure [SSS555] and shall be capable of incorporating vector format and Compressed ADRG (CADRG) maps. [SSS281]
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  operatorPassword : String
  mediaType        : String
  mediaContent     : String
  deriving DecidableEq, Repr

structure Output where
  success          : Bool
  message          : String
  deriving DecidableEq, Repr

-- IMPL: Password protection and media type checking

def Spec : Contract Input Output where
  pre  := fun i => i.operatorPassword ≠ "" ∧
                  (i.mediaType = "CD-ROM" ∨ i.mediaType = "other storage device")
  post := fun i o => (o.success = true ↔
                       (i.operatorPassword = "correct" ∧
                        (i.mediaType = "CD-ROM" → i.mediaContent ∈ ["NIMA DTED", "DFAD", "ADRG", "scanned hard copy maps"]) ∧
                        (i.mediaType = "other storage device" → i.mediaContent ∈ ["NIMA DTED", "DFAD", "ADRG", "scanned hard copy maps"]))) ∧
                 (o.success = false ↔
                  (i.operatorPassword ≠ "correct" ∨
                   (i.mediaType = "CD-ROM" ∧ i.mediaContent ∉ ["NIMA DTED", "DFAD", "ADRG", "scanned hard copy maps"]) ∨
                   (i.mediaType = "other storage device" ∧ i.mediaContent ∉ ["NIMA DTED", "DFAD", "ADRG", "scanned hard copy maps"])))

example : Spec.pre { operatorPassword := "correct", mediaType := "CD-ROM", mediaContent := "NIMA DTED" } ∧
          Spec.post { operatorPassword := "correct", mediaType := "CD-ROM", mediaContent := "NIMA DTED" }
                    { success := true, message := "Software upgrade installed successfully" } := by
  unfold Spec; decide

example : Spec.pre { operatorPassword := "wrong", mediaType := "CD-ROM", mediaContent := "NIMA DTED" } ∧
          Spec.post { operatorPassword := "wrong", mediaType := "CD-ROM", mediaContent := "NIMA DTED" }
                    { success := false, message := "Incorrect password" } := by
  unfold Spec; decide
