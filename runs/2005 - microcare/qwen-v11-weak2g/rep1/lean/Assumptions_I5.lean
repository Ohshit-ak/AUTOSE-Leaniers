import ContractForge
open ContractForge

-- Assumptions/I5: System should calculate Claim Amount only based on treatment matrix
-- compiles: True · rejects_bad_example: True · checked: True

structure Treatment where
  code : String
  amount : Nat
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
  post := fun i o => (o.claimAmount = 0 ↔ i.treatments.all (fun t => t.amount = 0)) ∧
                     (o.claimAmount > 0 ↔ i.treatments.any (fun t => t.amount > 0))

example : Spec.pre { treatments := [] } ∧
          Spec.post { treatments := [] }
                    { claimAmount := 0 } := by
  unfold Spec; decide

example : Spec.pre { treatments := [{ code := "A", amount := 100 },
                                     { code := "B", amount := 200 }] } ∧
          Spec.post { treatments := [{ code := "A", amount := 100 },
                                      { code := "B", amount := 200 }] }
                    { claimAmount := 300 } := by
  unfold Spec; decide
