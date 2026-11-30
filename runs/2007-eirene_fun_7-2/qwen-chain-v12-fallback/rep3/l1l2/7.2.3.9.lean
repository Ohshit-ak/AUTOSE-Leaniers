import ContractForge
open ContractForge

-- 7.2.3.9: 7.2.3.9 When the mobile changes network automatically, a visual and audible indication shall be given. (M)

-- L0 spec

structure Input where
  mobileNetwork : String
  deriving DecidableEq, Repr

structure Output where
  visualIndication : Bool
  audibleIndication : Bool
  newNetwork : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.mobileNetwork ≠ ""
  post := fun i o => o.visualIndication = true ∧
                     o.audibleIndication = true ∧
                     o.newNetwork ≠ i.mobileNetwork

example : Spec.pre { mobileNetwork := "Network A" } ∧
          Spec.post { mobileNetwork := "Network A" }
                    { visualIndication := true, audibleIndication := true, newNetwork := "Network B" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { visualIndication := true,
    audibleIndication := true,
    newNetwork := x.mobileNetwork ++ "X" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
