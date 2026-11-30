import ContractForge
open ContractForge

-- 2.6.3.4/S1: The Development Team shall develop and then send out release notes via e-mail to all Project Team after each [SYSTEM NAME] build deployed to the Staging environment.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  buildNotes : String
  deriving DecidableEq, Repr

structure Output where
  sentToTeam : Bool
  deriving DecidableEq, Repr

-- IMPL: Send e-mail to the Project Team with the build notes

def Spec : Contract Input Output where
  pre  := fun i => i.buildNotes ≠ ""
  post := fun i o => o.sentToTeam = true

example : Spec.pre { buildNotes := "Staging environment build notes." } ∧
          Spec.post { buildNotes := "Staging environment build notes." }
                    { sentToTeam := true } := by
  unfold Spec; decide
