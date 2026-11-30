import ContractForge
open ContractForge

-- 5.1/S3: Level of completeness: A VCD Package will show its full potential when all the requested attestations (all that are necessary to prove all requested criteria) are contained in it.
-- compiles: True · rejects_bad_example: None · checked: True

structure Attestation where
  criteria : String
  deriving DecidableEq, Repr

structure VCDPackage where
  attestations : List Attestation
  deriving DecidableEq, Repr

structure Input where
  criteria : String
  attestations : List Attestation
  deriving DecidableEq, Repr

structure Output where
  shown : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.criteria ≠ ""
  post := fun i o => o.shown = true ↔
    ∃ a ∈ i.attestations, a.criteria = i.criteria

example : Spec.pre { criteria := "security", attestations := [{ criteria := "security" }] } ∧
          Spec.post { criteria := "security", attestations := [{ criteria := "security" }] }
                    { shown := true } := by
  unfold Spec; decide
