import ContractForge
open ContractForge

-- 3.2.2.1/S1: The TCS shall be capable of being interoperable with Predator and Outrider UAVs across the 5 levels of UAV interaction. [SSS011] The TCS shall have the capability to control and monitor multiple types of AVs. [SSS112] TCS shall notify the operator when AV performance parameters are out of limits. [SSS113] The TCS shall provide the capability to pass control of an AV to another TCS [SSS114], and receive control of an AV from another TCS [SSS115].
-- compiles: False · rejects_bad_example: None · checked: False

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
  pre  := fun i => i.avType ≠ "" ∧ i.performanceParams.Nodup
  post := fun i o =>
    o.control = i.control ∧
    o.performanceParams = i.performanceParams ∧
    (o.notify = true ↔ ∃ p ∈ i.performanceParams, p > 100) ∧
    (o.control = true → ∃ otherTCS, otherTCS.control = false ∧ otherTCS.performanceParams = i.performanceParams) ∧
    (o.control = false → ∃ otherTCS, otherTCS.control = true ∧ otherTCS.performanceParams = i.performanceParams)

example : Spec.pre { avType := "Predator", control := true, performanceParams := [80, 90, 110] } ∧
          Spec.post { avType := "Predator", control := true, performanceParams := [80, 90, 110] }
                     { control := true, performanceParams := [80, 90, 110], notify := true } := by
  unfold Spec; decide
