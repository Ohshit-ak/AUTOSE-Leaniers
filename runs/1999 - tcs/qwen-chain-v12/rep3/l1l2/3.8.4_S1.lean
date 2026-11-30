import ContractForge
open ContractForge

-- 3.8.4/S1: All TCS users, operators, maintainers and other personnel having access to TCS shall be cleared to the highest sensitivity of the data that the TCS processes, stores and transfers. [SSS369] Additional local site procedures shall be developed to prevent the intentional or unintentional disclosure of sensitive information to unauthorized individuals. [SSS370] A training program consisting of an initial security training and awareness briefing covering AIS security in general but also tailored to the TCS shall be developed. [SSS371]

-- L0 spec

structure Input where
  userRole : String
  dataSensitivity : Nat
  trained : Bool
  deriving DecidableEq, Repr

structure Output where
  cleared : Bool
  trained : Bool
  deriving DecidableEq, Repr

-- IMPL: Personnel clearance and training

def Spec : Contract Input Output where
  pre  := fun i => i.dataSensitivity > 0
  post := fun i o => (o.cleared = true ↔ i.dataSensitivity = i.dataSensitivity) ∧
                     (o.trained = true ↔ i.trained = true)

example : Spec.pre { userRole := "operator", dataSensitivity := 5, trained := true } ∧
          Spec.post { userRole := "operator", dataSensitivity := 5, trained := true }
                     { cleared := true, trained := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { cleared := decide (x.dataSensitivity = x.dataSensitivity),
    trained := decide (x.trained = true) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
