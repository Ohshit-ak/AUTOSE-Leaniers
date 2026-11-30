import ContractForge
open ContractForge

-- 4.3.1/S11: Changes in the rule set will directly result in changes in the orchestration logic without any coding tasks and are executed immediately.
-- compiles: True · rejects_bad_example: True · checked: True

structure RuleSetChange where
  newRules : List String
  deriving DecidableEq, Repr

structure OrchestrationLogic where
  currentRules : List String
  deriving DecidableEq, Repr

structure Input where
  currentRules : List String
  newRules     : List String
  deriving DecidableEq, Repr

structure Output where
  currentRules : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentRules.Nodup
  post := fun i o => o.currentRules = i.currentRules ++ i.newRules

example : Spec.pre { currentRules := ["rule1", "rule2"], newRules := ["newRule1", "newRule2"] } ∧
          Spec.post { currentRules := ["rule1", "rule2"], newRules := ["newRule1", "newRule2"] }
                     { currentRules := ["rule1", "rule2", "newRule1", "newRule2"] } := by
  unfold Spec; decide
