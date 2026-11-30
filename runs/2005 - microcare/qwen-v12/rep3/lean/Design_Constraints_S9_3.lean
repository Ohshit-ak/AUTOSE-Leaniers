import ContractForge
open ContractForge

-- Design Constraints/S9#3: The authorized user can alter / amend the Claim if required.
-- compiles: False · rejects_bad_example: None · checked: False

structure Claim where
  id       : Nat
  amount   : Nat
  status   : String
  deriving DecidableEq, Repr

structure Input where
  claims   : List Claim
  claimId  : Nat
  newAmount : Nat
  deriving DecidableEq, Repr

structure Output where
  claims   : List Claim
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.claimId < i.claims.length ∧ i.claims.get! i.claimId.status = "authorized"
  post := fun i o => o.claims = i.claims.map (fun c =>
    if c.id = i.claimId then
      { c with amount := i.newAmount, status := "amended" }
    else
      c)

example : Spec.pre { claims := [{ id := 1, amount := 100, status := "authorized" },
                                { id := 2, amount := 200, status := "pending" }],
                    claimId := 1, newAmount := 150 } ∧
          Spec.post { claims := [{ id := 1, amount := 100, status := "authorized" },
                                  { id := 2, amount := 200, status := "pending" }],
                      claimId := 1, newAmount := 150 }
                    { claims := [{ id := 1, amount := 150, status := "amended" },
                                 { id := 2, amount := 200, status := "pending" }] } := by
  unfold Spec; decide
