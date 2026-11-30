import ContractForge
open ContractForge

-- 11.2.2.1: 11.2.2.1 Functional numbers must be unique within the domain of operation. Since the number must be independent of networks, each number must be unique across all networks (including implementation of EIRENE facilities on public networks). (M)

-- L0 spec

structure Input where
  functionalNumber : String
  networks        : List String
  deriving DecidableEq, Repr

structure Output where
  unique : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.functionalNumber ≠ ""
  post := fun i o => o.unique = true ↔
    (∀ n1 ∈ i.networks, ∀ n2 ∈ i.networks, n1 ≠ n2 →
      (n1.contains i.functionalNumber = false) ∨
      (n2.contains i.functionalNumber = false))

example : Spec.pre { functionalNumber := "F123", networks := [] } ∧ Spec.post { functionalNumber := "F123", networks := [] } { unique := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { unique := decide ((∀ n1 ∈ x.networks, ∀ n2 ∈ x.networks, n1 ≠ n2 →
      (n1.contains x.functionalNumber = false) ∨
      (n2.contains x.functionalNumber = false))) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
