import ContractForge
open ContractForge

-- Assumptions/I5: System should calculate Claim Amount only based on treatment matrix
-- compiles: False · rejects_bad_example: None · checked: False

structure Treatment where
  code : String
  amount : Nat
  deriving DecidableEq, Repr

structure Input where
  treatments : List Treatment
  claim : String
  deriving DecidableEq, Repr

structure Output where
  amount : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.claim ≠ ""
  post := fun i o => o.amount = (i.treatments.filter (fun t => t.code = i.claim)).amount

example : Spec.pre { treatments := [{ code := "A1", amount := 500 },
                                     { code := "B2", amount := 750 }],
                     claim := "A1" } ∧
          Spec.post { treatments := [{ code := "A1", amount := 500 },
                                     { code := "B2", amount := 750 }],
                     claim := "A1" }
                    { amount := 500 } := by
  unfold Spec; decide
