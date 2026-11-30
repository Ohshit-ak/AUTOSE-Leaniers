import ContractForge
open ContractForge

-- 4.3.1/S1#2: The piloting phase of the Austrian VCD implementation will include several selected stakeholders, which take up key positions in the Austrian procurement landscape.

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { selectedStakeholders := x.stakeholders.filter (fun s => s ∈ x.stakeholders).toList.nodup }
