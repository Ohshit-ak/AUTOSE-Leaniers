import ContractForge
open ContractForge

-- 2.6.3.4/S1: The Development Team shall develop and then send out release notes via e-mail to all Project Team after each [SYSTEM NAME] build deployed to the Staging environment.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  buildNotes : String
  projectTeamEmails : List String
  buildDeployedToStaging : Bool
  deriving DecidableEq, Repr

structure Output where
  sentToProjectTeam : Bool
  deriving DecidableEq, Repr

-- IMPL: The release notes are sent via e-mail to the project team after the build is deployed to the Staging environment.

def sendEmail (email : String) (notes : String) : Bool := true

def Spec : Contract Input Output where
  pre  := fun i => i.buildDeployedToStaging
  post := fun i o => o.sentToProjectTeam ↔
    i.buildDeployedToStaging ∧
    (∀ e ∈ i.projectTeamEmails, sendEmail e i.buildNotes)

example : Spec.pre { buildNotes := "Staging build 123", projectTeamEmails := ["alice@example.com", "bob@example.com"], buildDeployedToStaging := true } ∧
          Spec.post { buildNotes := "Staging build 123", projectTeamEmails := ["alice@example.com", "bob@example.com"], buildDeployedToStaging := true }
                    { sentToProjectTeam := true } := by
  unfold Spec; decide
