import ContractForge
open ContractForge

-- Design Constraints/S9#3: The authorized user can alter / amend the Claim if required.
-- compiles: True · rejects_bad_example: None · checked: False

structure Claim where
  id       : Nat
  status   : String
  amount   : Nat
  deriving DecidableEq, Repr

structure Input where
  claims   : List Claim
  claimId  : Nat
  newStatus : String
  newAmount : Nat
  deriving DecidableEq, Repr

structure Output where
  claims   : List Claim
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.claimId < i.claims.length
  post := fun i o => o.claims = i.claims.map (fun c =>
    if c.id = i.claimId then
      { id := c.id, status := i.newStatus, amount := i.newAmount }
    else
      c
  )

example : Spec.pre { claims := [{ id := 1, status := "pending", amount := 1000 },
                                 { id := 2, status := "approved", amount := 500 }],
                     claimId := 1, newStatus := "approved", newAmount := 1200 } ∧
          Spec.post { claims := [{ id := 1, status := "approved", amount := 1200 },
                                  { id := 2, status := "approved", amount := 500 }],
                      claimId := 1, newStatus := "approved", newAmount := 1200 }
                    { claims := [{ id := 1, status := "approved", amount := 1200 },
                                 { id := 2, status := "approved", amount := 500 }] } := by
  unfold Spec; decide
