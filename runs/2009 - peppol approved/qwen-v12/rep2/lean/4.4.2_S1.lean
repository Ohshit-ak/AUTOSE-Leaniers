import ContractForge
open ContractForge

-- 4.4.2/S1: The piloting phase of the Italian VCD service will include the technical actions identified by the implementation plan and some interfacing events to reach selected stakeholders and define through their input the driving conditions for the VCD setup.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  actions : List String
  stakeholders : List String
  deriving DecidableEq, Repr

structure Output where
  drivingConditions : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.actions ≠ [] ∧ i.stakeholders ≠ []
  post := fun i o => (∀ a ∈ i.actions, o.drivingConditions.contains a) ∧
                     (∀ s ∈ i.stakeholders, o.drivingConditions.contains s)

example : Spec.pre { actions := ["action1", "action2"], stakeholders := ["stakeholder1", "stakeholder2"] } ∧
          Spec.post { actions := ["action1", "action2"], stakeholders := ["stakeholder1", "stakeholder2"] }
                    { drivingConditions := ["action1", "action2", "stakeholder1", "stakeholder2"] } := by
  unfold Spec; decide
