import ContractForge
open ContractForge

-- Design Constraints/S2: All the level of details will have a master table in order to update as per the program requirements.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  distributorId : Nat
  details       : String
  deriving DecidableEq, Repr

structure Output where
  updated       : Bool
  newDetails    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.distributorId ≠ 0
  post := fun i o => o.updated = true ∧
                     o.newDetails = if i.details = "active" then "inactive" else "active"

example : Spec.pre { distributorId := 1, details := "active" } ∧
          Spec.post { distributorId := 1, details := "active" }
                    { updated := true, newDetails := "inactive" } := by
  unfold Spec; decide
