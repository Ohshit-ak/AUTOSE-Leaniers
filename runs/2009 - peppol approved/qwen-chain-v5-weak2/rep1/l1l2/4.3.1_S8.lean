import ContractForge
open ContractForge

-- 4.3.1/S8: This way, the Austrian VCD implementation will ensure full pan-European interoperability and will lead to a dynamic situation regarding the legal rule set and its flexibility to adapt to legal and organisational changes.

-- L0 spec

structure Input where
  legalRules : List String
  deriving DecidableEq, Repr

structure Output where
  legalRules : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.legalRules.Nodup ∧
                 (i.legalRules.all (fun r => r.length > 0)) ∧
                 (List.Pairwise (fun r1 r2 => r1.length ≤ r2.length) i.legalRules)
  post := fun i o => o.legalRules = i.legalRules.filter (fun r => r.length > 0) ∧
                     (List.Pairwise (fun r1 r2 => r1.length ≤ r2.length) o.legalRules)

example : Spec.pre { legalRules := ["rule1", "rule2", "rule3"] } ∧
          Spec.post { legalRules := ["rule1", "rule2", "rule3"] }
                    { legalRules := ["rule1", "rule2", "rule3"] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { legalRules := x.legalRules.filter (fun r => r.length > 0) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
