import ContractForge
open ContractForge

-- Design Constraints/S2: All the level of details will have a master table in order to update as per the program requirements.
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  distributorId : Nat
  detailLevel   : Nat
  deriving DecidableEq, Repr

structure Output where
  updated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.distributorId ≠ 0 ∧ i.detailLevel ≠ 0
  post := fun i o => o.updated = true ↔
                     (i.detailLevel = 1 →
                      -- IMPL: Update distributor name in master table
                      true) ∧
                     (i.detailLevel = 2 →
                      -- IMPL: Update distributor address in master table
                      true) ∧
                     (i.detailLevel = 3 →
                      -- IMPL: Update distributor phone number in master table
                      true)

example : Spec.pre { distributorId := 123, detailLevel := 1 } ∧
          Spec.post { distributorId := 123, detailLevel := 1 }
                    { updated := true } := by
  unfold Spec; decide
