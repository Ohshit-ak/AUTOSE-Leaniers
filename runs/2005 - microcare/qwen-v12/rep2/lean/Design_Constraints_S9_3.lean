import ContractForge
open ContractForge

-- Design Constraints/S9#3: The authorized user can alter / amend the Claim if required.
-- compiles: True · rejects_bad_example: True · checked: True

structure Claim where
  id       : Nat
  amount   : Nat
  description : String
  status   : String
  amended  : Bool
  deriving DecidableEq, Repr

structure Input where
  id         : Nat
  amount     : Nat
  description : String
  status     : String
  amended    : Bool
  authorized : Bool
  deriving DecidableEq, Repr

structure Output where
  id         : Nat
  amount     : Nat
  description : String
  status     : String
  amended    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.authorized
  post := fun i o => o.id = i.id ∧
                     (o.amended = true ↔ i.amended = false ∨ i.amount ≠ o.amount ∨ i.description ≠ o.description ∨ i.status ≠ o.status)

example : Spec.pre { id := 1, amount := 100, description := "Test claim", status := "Pending", amended := false, authorized := true } ∧ Spec.post { id := 1, amount := 100, description := "Test claim", status := "Pending", amended := false, authorized := true } { id := 1, amount := 100, description := "Test claim", status := "Pending", amended := true } := by
  unfold Spec; decide
