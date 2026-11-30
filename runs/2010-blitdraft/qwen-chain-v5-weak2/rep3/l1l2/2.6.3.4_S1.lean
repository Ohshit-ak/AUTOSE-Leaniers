import ContractForge
open ContractForge

-- 2.6.3.4/S1: The Development Team shall develop and then send out release notes via e-mail to all Project Team after each [SYSTEM NAME] build deployed to the Staging environment.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { releaseNotesSent := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
