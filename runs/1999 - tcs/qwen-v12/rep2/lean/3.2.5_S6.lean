import ContractForge
open ContractForge

-- 3.2.5/S6: Where applicable, TCS data burst messages shall comply with Variable Message Formats. [SSS215] The TCS shall export and disseminate formatted NITF 2.0 files [SSS558], digital imagery (if applicable) [SSS218], RS-170A video (with as well as without overlay) [SSS219], and tactical communication messages [SSS220].
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  files : List String
  deriving DecidableEq, Repr

structure Output where
  compliant : Bool
  formats : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.files.length = 2
  post := fun i o => o.compliant = true ↔
    (i.files.contains "NITF_2.0" ∧
     i.files.contains "RS-170A" ∧
     i.files.contains "Tactical_Communication" ∧
     (i.files.contains "Digital_Imagery" ∨ i.files.contains "NITF_2.0"))

example : Spec.pre { files := ["NITF_2.0", "RS-170A"] } ∧ Spec.post { files := ["NITF_2.0", "RS-170A"] } { compliant := false, formats := ["NITF_2.0", "RS-170A", "Tactical_Communication"] } := by
  unfold Spec; decide
