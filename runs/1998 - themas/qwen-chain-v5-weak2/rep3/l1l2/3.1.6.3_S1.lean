import ContractForge
open ContractForge

-- 3.1.6.3/S1: This process shall recognize the values for the requested heating or cooling unit and the ON or OFF status that is being requested.

-- L0 spec

structure Input where
  unitId : Nat
  operation : String
  deriving DecidableEq, Repr

structure Output where
  signal : String
  status : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.operation ∈ ["heating", "cooling", "on", "off"]
  post := fun i o => (o.signal = "H" ↔ i.operation = "heating") ∧
                     (o.signal = "C" ↔ i.operation = "cooling") ∧
                     (o.status = "ON" ↔ i.operation = "on") ∧
                     (o.status = "OFF" ↔ i.operation = "off")

example : Spec.pre { unitId := 1, operation := "heating" } ∧ Spec.post { unitId := 1, operation := "heating" } { signal := "H", status := "" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { signal := if x.operation = "heating" then "H" else if x.operation = "cooling" then "C" else "N",
    status := if x.operation = "on" then "ON" else if x.operation = "off" then "OFF" else "X" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
