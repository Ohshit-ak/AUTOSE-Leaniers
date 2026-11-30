import ContractForge
open ContractForge

-- 3.2.5/S6: Where applicable, TCS data burst messages shall comply with Variable Message Formats. [SSS215] The TCS shall export and disseminate formatted NITF 2.0 files [SSS558], digital imagery (if applicable) [SSS218], RS-170A video (with as well as without overlay) [SSS219], and tactical communication messages [SSS220].
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  files : List String
  deriving DecidableEq, Repr

structure Output where
  compliant : Bool
  niftf20   : Option String
  imagery   : Option String
  rs170a   : Option String
  comm     : Option String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.files.length = 2
  post := fun i o => o.compliant = true ∧
    (o.niftf20 = some "NITF20" ↔ "NITF20" ∈ i.files) ∧
    (o.imagery = some "IMAGERY" ↔ "IMAGERY" ∈ i.files) ∧
    (o.rs170a = some "RS-170A" ↔ "RS-170A" ∈ i.files) ∧
    (o.comm = some "TACTICAL COMM" ↔ "TACTICAL COMM" ∈ i.files)

example : Spec.pre { files := ["NITF20", "IMAGERY"] } ∧ Spec.post { files := ["NITF20", "IMAGERY"] } { compliant := true, niftf20 := some "NITF20", imagery := some "IMAGERY", rs170a := none, comm := none } := by
  unfold Spec; decide
