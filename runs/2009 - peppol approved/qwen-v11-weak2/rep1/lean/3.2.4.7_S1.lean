import ContractForge
open ContractForge

-- 3.2.4.7/S1: Description Any VCD package that is created by a VCD system should be an artefact that can be interpreted without using specific technology.
-- compiles: True · rejects_bad_example: True · checked: True

structure VCDPackage where
  content : String
  deriving DecidableEq, Repr

structure Input where
  vcdPackage : VCDPackage
  deriving DecidableEq, Repr

structure Output where
  valid : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.valid = true ↔
    i.vcdPackage.content.toList.all (fun c => c.isAlphanum || c == ' ' || c == '.' || c == ',' || c == ';' || c == ':' || c == '-' || c == '_')

example : Spec.pre { vcdPackage := { content := "example content" } } ∧
          Spec.post { vcdPackage := { content := "example content" } }
                    { valid := true } := by
  unfold Spec; decide
