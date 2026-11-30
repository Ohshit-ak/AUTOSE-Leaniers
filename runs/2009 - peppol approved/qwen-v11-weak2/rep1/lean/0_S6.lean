import ContractForge
open ContractForge

-- 0/S6: First of all, D2.1 will be updated and improved in the following respects:
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  items : List String
  limit : Nat
  deriving DecidableEq, Repr

structure Output where
  modifiedItems : List String
  count : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.items.Nodup ∧ 0 < i.limit
  post := fun i o => o.count = i.items.length ∧
                     o.modifiedItems.length = min i.items.length i.limit ∧
                     ∀ it ∈ o.modifiedItems, it ∈ i.items

example : Spec.pre { items := ["a", "b", "c"], limit := 3 } ∧
          Spec.post { items := ["a", "b", "c"], limit := 3 }
                    { modifiedItems := ["a", "b", "c"], count := 3 } := by
  unfold Spec; decide
