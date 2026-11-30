import ContractForge
open ContractForge

-- 3.2.2.1.1.1/S1: The TCS shall allow the operator to command the flight behavior characteristics inherent to the selected AV. [SSS128] The operator shall have the capability to initiate as well as change, to include as a minimum manual override, flight behaviors by sending the proper control commands to the UAV. [SSS129]

-- L0 spec

structure Input where
  flightBehavior : String
  manualOverride : Bool
  deriving DecidableEq, Repr

structure Output where
  flightBehavior : String
  manualOverride : Bool
  accepted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.manualOverride = false
  post := fun i o => o.accepted = true ↔
    (o.flightBehavior = i.flightBehavior ∧
     o.manualOverride = i.manualOverride)

example : Spec.pre { flightBehavior := "stabilize", manualOverride := false } ∧
          Spec.post { flightBehavior := "stabilize", manualOverride := false }
                     { accepted := true, flightBehavior := "stabilize", manualOverride := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { flightBehavior := x.flightBehavior, manualOverride := x.manualOverride, accepted := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
