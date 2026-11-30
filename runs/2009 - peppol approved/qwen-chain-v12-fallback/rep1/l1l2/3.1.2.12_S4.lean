import ContractForge
open ContractForge

-- 3.1.2.12/S4: Requirement An economic operator MUST be able to act as an issuing body for candidate statements or other evidence that cannot be directly or electronically retrieved by the VCD system.

-- L0 spec

structure Input where
  economicOperatorId : String
  candidateStatements : List String
  evidence : List String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.economicOperatorId ≠ ""
  post := fun i o => (o.accepted = true ↔
    (i.candidateStatements ≠ [] ∨ i.evidence ≠ []) ∧
    i.candidateStatements.all (fun s => s ≠ "") ∧
    i.evidence.all (fun e => e ≠ ""))

example : Spec.pre { economicOperatorId := "OP123", candidateStatements := ["CS1"], evidence := ["E1"] } ∧
          Spec.post { economicOperatorId := "OP123", candidateStatements := ["CS1"], evidence := ["E1"] }
                    { accepted := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accepted := decide ((x.candidateStatements ≠ [] ∨ x.evidence ≠ []) ∧
    x.candidateStatements.all (fun s => s ≠ "") ∧
    x.evidence.all (fun e => e ≠ "")) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
