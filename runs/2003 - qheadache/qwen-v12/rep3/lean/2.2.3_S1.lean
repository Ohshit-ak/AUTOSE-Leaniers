import ContractForge
open ContractForge

-- 2.2.3/S1: The product must count and display the number of the user' asction.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  actions : List String
  count   : Nat
  deriving DecidableEq, Repr

structure Output where
  count : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.actions.Nodup
  post := fun i o => o.count = i.actions.length

example : Spec.pre { actions := ["action1", "action2"], count := 2 } ∧
          Spec.post { actions := ["action1", "action2"], count := 2 }
                    { count := 2 } := by
  unfold Spec; decide
