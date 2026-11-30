import ContractForge
open ContractForge

-- 4/ease-of-use/R7: The System must allow persistent defaults for data entry where desirable. These defaults should include: user-definable values; values same as previous item; values derived from context, e.g. date, file reference, user identifier;
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  defaults : List String
  deriving DecidableEq, Repr

structure Output where
  value : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.defaults ≠ []
  post := fun i o => o.value = i.defaults.headD ""

example : Spec.pre { defaults := ["default1", "default2"] } ∧
          Spec.post { defaults := ["default1", "default2"] }
                    { value := "default1" } := by
  unfold Spec; decide
