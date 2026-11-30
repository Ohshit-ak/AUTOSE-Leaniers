import ContractForge
open ContractForge

-- 2.6.3.4/S1: The Development Team shall develop and then send out release notes via e-mail to all Project Team after each [SYSTEM NAME] build deployed to the Staging environment.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  buildNotes : String
  buildNumber : Nat
  deriving DecidableEq, Repr

structure Output where
  releaseNotesSent : Bool
  deriving DecidableEq, Repr

-- IMPL: The release notes are sent via e-mail to all Project Team members after the build is deployed to the Staging environment.

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.releaseNotesSent = true

example : Spec.pre { buildNotes := "New features and bug fixes.", buildNumber := 1234 } ∧
          Spec.post { buildNotes := "New features and bug fixes.", buildNumber := 1234 }
                    { releaseNotesSent := true } := by
  unfold Spec; decide
