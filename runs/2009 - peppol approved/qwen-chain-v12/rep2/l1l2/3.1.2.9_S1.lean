import ContractForge
open ContractForge

-- 3.1.2.9/S1: Description If an economic operator decides to participate in a particular Call for Tender he can directly retrieve information about relevant evidences and related criteria by using the information published in the Call for Tender.

-- L0 spec

structure Input where
  evidences : List String
  criteria  : List String
  deriving DecidableEq, Repr

structure Output where
  relevantEvidences : List String
  relevantCriteria  : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.evidences.Nodup ∧ i.criteria.Nodup
  post := fun i o => o.relevantEvidences ⊆ i.evidences ∧
                     o.relevantCriteria  ⊆ i.criteria ∧
                     o.relevantEvidences ≠ [] ∧
                     o.relevantCriteria  ≠ []

example : Spec.pre { evidences := ["e1", "e2"], criteria := ["c1", "c2"] } ∧
          Spec.post { evidences := ["e1", "e2"], criteria := ["c1", "c2"] }
                    { relevantEvidences := ["e1"], relevantCriteria := ["c1"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { relevantEvidences := x.evidences.filter (fun e => x.criteria.contains e),
    relevantCriteria := x.criteria.filter (fun c => x.evidences.contains c) }
