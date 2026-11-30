import ContractForge
open ContractForge

-- 2.6.3.4/S1: The Development Team shall develop and then send out release notes via e-mail to all Project Team after each [SYSTEM NAME] build deployed to the Staging environment.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { sentToProjectTeam := decide (x.buildDeployedToStaging ∧
    (∀ e ∈ x.projectTeamEmails, sendEmail e x.buildNotes)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
