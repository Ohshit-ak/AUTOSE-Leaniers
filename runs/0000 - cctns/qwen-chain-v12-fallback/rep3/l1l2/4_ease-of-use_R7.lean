import ContractForge
open ContractForge

-- 4/ease-of-use/R7: The System must allow persistent defaults for data entry where desirable. These defaults should include: user-definable values; values same as previous item; values derived from context, e.g. date, file reference, user identifier;

-- L0 spec

structure Input where
  defaults : List String
  previous : String
  context  : String
  deriving DecidableEq, Repr

structure Output where
  entry : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.defaults ≠ [] ∧ i.previous ≠ "" ∧ i.context ≠ ""
  post := fun i o => o.entry = i.defaults.headD "" ∨
                      o.entry = i.previous ∨
                      o.entry = i.context

example : Spec.pre { defaults := ["default1", "default2"], previous := "prev1", context := "ctx1" } ∧
          Spec.post { defaults := ["default1", "default2"], previous := "prev1", context := "ctx1" }
                    { entry := "default1" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { entry := x.defaults.headD "" ∨
             x.previous ∨
             x.context }
