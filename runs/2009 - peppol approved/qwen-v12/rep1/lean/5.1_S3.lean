import ContractForge
open ContractForge

-- 5.1/S3: Level of completeness: A VCD Package will show its full potential when all the requested attestations (all that are necessary to prove all requested criteria) are contained in it.
-- compiles: True · rejects_bad_example: True · checked: True

structure Attestation where
  criteria : String
  deriving DecidableEq, Repr

structure VCDPackage where
  attestations : List Attestation
  deriving DecidableEq, Repr

structure Output where
  fullPotential : Bool
  deriving DecidableEq, Repr

def Spec : Contract VCDPackage Output where
  pre  := fun _ => True
  post := fun i o => o.fullPotential = true ↔ i.attestations.Nodup ∧
                     i.attestations.all (fun a => a.criteria ≠ "")

example : Spec.pre { attestations := [{ criteria := "c1" }, { criteria := "c2" }] } ∧
          Spec.post { attestations := [{ criteria := "c1" }, { criteria := "c2" }] }
                     { fullPotential := true } := by
  unfold Spec; decide
