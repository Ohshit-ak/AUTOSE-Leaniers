import ContractForge
open ContractForge

-- 3.2.2.1.1.1/S1: The TCS shall allow the operator to command the flight behavior characteristics inherent to the selected AV. [SSS128] The operator shall have the capability to initiate as well as change, to include as a minimum manual override, flight behaviors by sending the proper control commands to the UAV. [SSS129]

-- L0 spec

structure Input where
  flightBehavior : String
  overrideMode   : Bool
  command       : String
  deriving DecidableEq, Repr

structure Output where
  flightBehavior : String
  overrideMode   : Bool
  success        : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.command ≠ ""
  post := fun i o => (o.success = true ↔
    (i.overrideMode = true → o.flightBehavior = i.command) ∧
    (i.overrideMode = false → o.flightBehavior = i.flightBehavior)) ∧
    (o.success = false ↔
      i.overrideMode = false ∧ i.flightBehavior ≠ i.command)

example : Spec.pre { flightBehavior := "hover", overrideMode := true, command := "land" } ∧ Spec.post { flightBehavior := "hover", overrideMode := true, command := "land" } { flightBehavior := "land", overrideMode := true, success := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { flightBehavior := if x.overrideMode then x.command else x.flightBehavior,
    overrideMode := x.overrideMode,
    success := decide (¬ (x.overrideMode = false ∧ x.flightBehavior ≠ x.command)) }
