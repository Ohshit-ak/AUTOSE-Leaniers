import ContractForge
open ContractForge

-- 3.1.2.12/S4: Requirement An economic operator MUST be able to act as an issuing body for candidate statements or other evidence that cannot be directly or electronically retrieved by the VCD system.

-- L0 spec

structure Input where
  economicOperatorId : Nat
  candidateStatements : List String
  deriving DecidableEq, Repr

structure Output where
  actingAsIssuingBody : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.economicOperatorId ≠ 0
  post := fun i o => (o.actingAsIssuingBody = true ↔
    i.candidateStatements.length > 0)

example : Spec.pre { economicOperatorId := 1, candidateStatements := ["statement1", "statement2"] } ∧
          Spec.post { economicOperatorId := 1, candidateStatements := ["statement1", "statement2"] }
                    { actingAsIssuingBody := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { actingAsIssuingBody := decide (x.candidateStatements.length > 0) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
