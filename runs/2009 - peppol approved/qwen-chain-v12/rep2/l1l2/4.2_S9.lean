import ContractForge
open ContractForge

-- 4.2/S9: With a total of eight pilot implementations plus the European Service Provider implementation of the pre-VCD mapping tool, the WP 2 will reach a wide geographical spread as well as a profound proof of the overall VCD concept.

-- L0 spec

structure Input where
  pilotImplementations : List String
  europeanServiceProvider : Bool
  deriving DecidableEq, Repr

structure Output where
  geographicalSpread : Nat
  proofOfConcept : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.pilotImplementations.Nodup ∧ i.europeanServiceProvider
  post := fun i o =>
    (o.geographicalSpread = 8) ∧
    (o.proofOfConcept = true ↔
      i.pilotImplementations.length = 8 ∧
      i.europeanServiceProvider = true)

example : Spec.pre { pilotImplementations := ["Germany", "France", "Spain", "Italy", "Netherlands", "Poland", "Sweden", "United Kingdom"], europeanServiceProvider := true } ∧
          Spec.post { pilotImplementations := ["Germany", "France", "Spain", "Italy", "Netherlands", "Poland", "Sweden", "United Kingdom"], europeanServiceProvider := true }
                    { geographicalSpread := 8, proofOfConcept := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { geographicalSpread := 8,
    proofOfConcept := decide (x.pilotImplementations.length = 8 ∧
      x.europeanServiceProvider = true) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
