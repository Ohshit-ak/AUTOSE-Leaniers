import ContractForge
open ContractForge

-- Design Constraints/I1: The voucher will be created ONLY by the authorized person.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  creator : String
  authorizedPerson : String
  deriving DecidableEq, Repr

structure Output where
  created : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.creator = i.authorizedPerson
  post := fun i o => o.created = true ↔ i.creator = i.authorizedPerson

example : Spec.pre { creator := "Alice", authorizedPerson := "Alice" } ∧
          Spec.post { creator := "Alice", authorizedPerson := "Alice" } { created := true } := by
  unfold Spec; decide
