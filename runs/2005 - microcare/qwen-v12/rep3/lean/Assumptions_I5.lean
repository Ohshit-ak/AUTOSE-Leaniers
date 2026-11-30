import ContractForge
open ContractForge

-- Assumptions/I5: System should calculate Claim Amount only based on treatment matrix
-- compiles: True · rejects_bad_example: True · checked: True

structure Treatment where
  treatmentCode : String
  amount        : Nat
  deriving DecidableEq, Repr

structure Claim where
  treatments : List Treatment
  deriving DecidableEq, Repr

structure Input where
  treatments : List Treatment
  deriving DecidableEq, Repr

structure Output where
  claimAmount : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.treatments.Nodup
  post := fun i o => o.claimAmount = (i.treatments.map (fun t => t.amount)).sum

example : Spec.pre { treatments := [{ treatmentCode := "A1", amount := 500 },
                                      { treatmentCode := "A2", amount := 750 }] } ∧
          Spec.post { treatments := [{ treatmentCode := "A1", amount := 500 },
                                      { treatmentCode := "A2", amount := 750 }] }
                    { claimAmount := 1250 } := by
  unfold Spec; decide
