import ContractForge
open ContractForge

-- 3.1.5.3.3/S2: This request shall include the designation of the heating or cooling unit and a flag to indicate whether that unit is to be turned on or off.

-- L0 spec

structure HeatingCoolingUnit where
  designation : String
  on          : Bool
  deriving DecidableEq, Repr

structure Input where
  designation : String
  on          : Bool
  deriving DecidableEq, Repr

structure Output where
  designation : String
  on          : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.designation = i.designation ∧
                     (o.on = true ↔ i.on) ∧
                     (o.on = false → o.designation = "OFF")

example : Spec.pre { designation := "HVAC123", on := true } ∧ Spec.post { designation := "HVAC123", on := true } { designation := "HVAC123", on := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { designation := x.designation,
    on := decide (x.on) }
