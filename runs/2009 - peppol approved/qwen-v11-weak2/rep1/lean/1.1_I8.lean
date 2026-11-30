import ContractForge
open ContractForge

-- 1.1/I8: Article 46 - suitability to pursue a professional activity: e.g. certificate of registration from thecommercial register
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  registrationCertificate : String
  deriving DecidableEq, Repr

structure Output where
  validForProfActivity : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.registrationCertificate ≠ ""
  post := fun i o => o.validForProfActivity = true ↔
    i.registrationCertificate.toList.all Char.isAlphanum = true ∧
    i.registrationCertificate.length = 15

example : Spec.pre { registrationCertificate := "123456789012345" } ∧
          Spec.post { registrationCertificate := "123456789012345" }
                    { validForProfActivity := true } := by
  unfold Spec; decide
