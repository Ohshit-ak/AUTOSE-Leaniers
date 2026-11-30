import ContractForge
open ContractForge

-- 1.1/I8: Article 46 - suitability to pursue a professional activity: e.g. certificate of registration from thecommercial register
-- compiles: True · rejects_bad_example: True · checked: True

structure Company where
  registrationNumber : String
  certificate : Option String
  deriving DecidableEq, Repr

structure Input where
  registrationNumber : String
  certificate : Option String
  deriving DecidableEq, Repr

structure Output where
  suitable : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.registrationNumber ≠ ""
  post := fun i o => o.suitable = true ↔ i.certificate.isSome

example : Spec.pre { registrationNumber := "123456789", certificate := some "valid" } ∧
          Spec.post { registrationNumber := "123456789", certificate := some "valid" }
                    { suitable := true } := by
  unfold Spec; decide
