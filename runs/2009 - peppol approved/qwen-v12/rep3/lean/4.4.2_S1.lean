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
  pre  := fun i => i.actions.Nodup ∧ i.stakeholders.Nodup
  post := fun i o => 
    (∀ a ∈ i.actions, ∃ c ∈ o.drivingConditions, c = a) ∧
    (o.drivingConditions.Nodup ∧ o.drivingConditions.length ≤ i.actions.length) ∧
    (∀ c ∈ o.drivingConditions, ∃ s ∈ i.stakeholders, c = s) ∧
    (o.drivingConditions.length = i.actions.length)

example : Spec.pre { actions := [], stakeholders := ["Stakeholder1", "Stakeholder2"] } ∧ Spec.post { actions := [], stakeholders := ["Stakeholder1", "Stakeholder2"] } { drivingConditions := [] } := by
  unfold Spec; decide
