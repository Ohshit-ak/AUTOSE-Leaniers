import ContractForge
open ContractForge

-- Design Constraints/S9#3: The authorized user can alter / amend the Claim if required.
-- compiles: True · rejects_bad_example: None · checked: False

structure Claim where
  id      : Nat
  status  : String
  amount  : Nat
  deriving DecidableEq, Repr

structure Input where
  claims  : List Claim
  claimId : Nat
  newAmount : Nat
  deriving DecidableEq, Repr

structure Output where
  claims  : List Claim
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.claimId < i.claims.length ∧ 0 < i.newAmount
  post := fun i o => o.claims = i.claims.map (fun c => 
    if c.id = i.claimId then 
      { c with amount := i.newAmount } 
    else 
      c) ∧
    ∃ c ∈ o.claims, c.id = i.claimId ∧ c.amount = i.newAmount

example : Spec.pre { claims := [{ id := 1, status := "open", amount := 1000 },
                                 { id := 2, status := "closed", amount := 500 }],
                     claimId := 1, newAmount := 1500 } ∧
          Spec.post { claims := [{ id := 1, status := "open", amount := 1500 },
                                 { id := 2, status := "closed", amount := 500 }],
                      claimId := 1, newAmount := 1500 }
                    { claims := [{ id := 1, status := "open", amount := 1500 },
                                 { id := 2, status := "closed", amount := 500 }] } := by
  unfold Spec; decide
