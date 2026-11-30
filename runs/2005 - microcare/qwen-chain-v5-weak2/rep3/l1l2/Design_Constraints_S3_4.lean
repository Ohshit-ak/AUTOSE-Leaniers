import ContractForge
open ContractForge

-- Design Constraints/S3#4: The system should generate message with two option "Continue - Yes/No" while the user trying to create a new VSP with an existing name, If the user press Yes the system will allow the user to enter the same, if not the system wont allow the new entry to save.

-- L0 spec

structure Input where
  vspName : String
  existingVSPs : List String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  message  : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.vspName ≠ ""
  post := fun i o => (o.accepted = true ↔
    i.existingVSPs.contains i.vspName) ∧
    (o.message = "Continue - Yes" ↔ o.accepted = true) ∧
    (o.message = "Continue - No" ↔ o.accepted = false)

example : Spec.pre { vspName := "exampleVSP", existingVSPs := ["testVSP"] } ∧
          Spec.post { vspName := "exampleVSP", existingVSPs := ["testVSP"] }
                    { accepted := false, message := "Continue - No" } := by
  unfold Spec; decide

example : Spec.pre { vspName := "exampleVSP", existingVSPs := ["exampleVSP"] } ∧
          Spec.post { vspName := "exampleVSP", existingVSPs := ["exampleVSP"] }
                    { accepted := true, message := "Continue - Yes" } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accepted := decide (x.existingVSPs.contains x.vspName),
    message := if x.existingVSPs.contains x.vspName then "Continue - Yes" else "Continue - No" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
