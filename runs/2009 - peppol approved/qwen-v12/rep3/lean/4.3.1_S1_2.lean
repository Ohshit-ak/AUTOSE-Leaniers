import ContractForge
open ContractForge

-- 4.3.1/S1#2: The piloting phase of the Austrian VCD implementation will include several selected stakeholders, which take up key positions in the Austrian procurement landscape.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  stakeholders : List String
  deriving DecidableEq, Repr

structure Output where
  selectedStakeholders : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.stakeholders.Nodup
  post := fun i o => o.selectedStakeholders.Nodup ∧
                     o.selectedStakeholders.length > 0 ∧
                     ∀ s ∈ o.selectedStakeholders, s ∈ i.stakeholders

example : Spec.pre { stakeholders := ["Procurement Agency", "Supplier A", "Supplier B"] } ∧
          Spec.post { stakeholders := ["Procurement Agency", "Supplier A", "Supplier B"] }
                    { selectedStakeholders := ["Procurement Agency", "Supplier A"] } := by
  unfold Spec; decide
