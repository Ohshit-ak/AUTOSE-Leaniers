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
  ruleSetChange : RuleSetChange
  deriving DecidableEq, Repr

structure Output where
  orchestrationLogic : OrchestrationLogic
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.ruleSetChange.newRules.Nodup
  post := fun i o => o.orchestrationLogic.currentRules = i.ruleSetChange.newRules

example : Spec.pre { ruleSetChange := { newRules := ["rule1", "rule2"] } } ∧
          Spec.post { ruleSetChange := { newRules := ["rule1", "rule2"] } }
                     { orchestrationLogic := { currentRules := ["rule1", "rule2"] } } := by
  unfold Spec; decide
