import ContractForge
open ContractForge

-- 4.3.1/S1#2: The piloting phase of the Austrian VCD implementation will include several selected stakeholders, which take up key positions in the Austrian procurement landscape.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  stakeholders : List String
  deriving DecidableEq, Repr

structure Output where
  selectedStakeholders : List String
  nodup : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.stakeholders.Nodup
  post := fun i o => o.selectedStakeholders.Nodup ∧
                     o.selectedStakeholders.length > 0 ∧
                     o.selectedStakeholders ⊆ i.stakeholders

example : Spec.pre { stakeholders := ["Procurement Agency A", "Procurement Agency B", "Procurement Agency C"] } ∧
          Spec.post { stakeholders := ["Procurement Agency A", "Procurement Agency B", "Procurement Agency C"] }
                    { selectedStakeholders := ["Procurement Agency A", "Procurement Agency B"], nodup := true } := by
  unfold Spec; decide
