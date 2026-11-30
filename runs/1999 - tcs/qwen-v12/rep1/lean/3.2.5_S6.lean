import ContractForge
open ContractForge

-- 3.2.5/S6: Where applicable, TCS data burst messages shall comply with Variable Message Formats. [SSS215] The TCS shall export and disseminate formatted NITF 2.0 files [SSS558], digital imagery (if applicable) [SSS218], RS-170A video (with as well as without overlay) [SSS219], and tactical communication messages [SSS220].
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  files : List String
  deriving DecidableEq, Repr

structure Output where
  compliant : Bool
  nits      : List String
  imagery   : List String
  video    : List String
  messages : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.files.length = 2
  post := fun i o => o.compliant = true ∧
    (o.nits.length = 1 ∧ o.nits.head ∈ i.files) ∧
    (o.imagery.length = 1 ∧ o.imagery.head ∈ i.files) ∧
    (o.video.length = 2 ∧ o.video.head ∈ i.files ∧ o.video.last ∈ i.files) ∧
    (o.messages.length = 1 ∧ o.messages.head ∈ i.files)

example : Spec.pre { files := ["NITF201", "IMAGERY1", "VIDEO1", "MESSAGE1"] } ∧
          Spec.post { files := ["NITF201", "IMAGERY1", "VIDEO1", "MESSAGE1"] }
                    { compliant := true, nits := ["NITF201"], imagery := ["IMAGERY1"], video := ["VIDEO1", "VIDEO2"], messages := ["MESSAGE1"] } := by
  unfold Spec; decide
