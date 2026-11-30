import ContractForge
open ContractForge

-- 0/S17: In reference to this, D2.2 will comprise a short overview of the updated state of practice and the relation to current more detailed results of WP2.

-- L0 spec

structure Input where
  overview : String
  deriving DecidableEq, Repr

structure Output where
  relatedToWP2 : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.overview ≠ ""
  post := fun i o =>
    o.relatedToWP2 = true

example : Spec.pre { overview := "Updated state of practice and relation to WP2" } ∧
          Spec.post { overview := "Updated state of practice and relation to WP2" }
                    { relatedToWP2 := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { relatedToWP2 := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
