import ContractForge
open ContractForge

-- 3.2.2.1/S1: The TCS shall be capable of being interoperable with Predator and Outrider UAVs across the 5 levels of UAV interaction. [SSS011] The TCS shall have the capability to control and monitor multiple types of AVs. [SSS112] TCS shall notify the operator when AV performance parameters are out of limits. [SSS113] The TCS shall provide the capability to pass control of an AV to another TCS [SSS114], and receive control of an AV from another TCS [SSS115].

-- L0 spec

structure Input where
  avType : String
  control : Bool
  performanceParams : List Nat
  deriving DecidableEq, Repr

structure Output where
  control : Bool
  performanceParams : List Nat
  notify : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.control = true
  post := fun i o => (o.control = true ↔ i.control = true) ∧
                     (o.performanceParams = i.performanceParams) ∧
                     (o.notify = true ↔
                      ∃ p ∈ i.performanceParams, p > 100) ∧
                     (o.performanceParams.length = i.performanceParams.length)

example : Spec.pre { avType := "Predator", control := true, performanceParams := [95, 105, 110] } ∧
          Spec.post { avType := "Predator", control := true, performanceParams := [95, 105, 110] }
                    { control := true, performanceParams := [95, 105, 110], notify := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { control := decide (x.control = true),
    performanceParams := x.performanceParams,
    notify := decide (∃ p ∈ x.performanceParams, p > 100) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
