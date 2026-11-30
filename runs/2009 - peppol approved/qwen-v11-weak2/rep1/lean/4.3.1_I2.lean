import ContractForge
open ContractForge

-- 4.3.1/I2: flexibility to meet the dynamics of the organisational and legal changes and
-- compiles: True · rejects_bad_example: None · checked: True

structure Rule where
  id : Nat
  content : String
  deriving DecidableEq, Repr

structure Action where
  id : Nat
  content : String
  deriving DecidableEq, Repr

structure Input where
  rules : List Rule
  deriving DecidableEq, Repr

structure Output where
  actions : List Action
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.rules.Nodup
  post := fun i o => o.actions.length = i.rules.length ∧
                     (∀ r ∈ i.rules, ∃ a ∈ o.actions, a.content = r.content)

example : Spec.pre { rules := [{ id := 1, content := "Rule 1" },
                               { id := 2, content := "Rule 2" }] } ∧
          Spec.post { rules := [{ id := 1, content := "Rule 1" },
                                 { id := 2, content := "Rule 2" }] }
                    { actions := [{ id := 1, content := "Rule 1" },
                                  { id := 2, content := "Rule 2" }] } := by
  unfold Spec; decide
