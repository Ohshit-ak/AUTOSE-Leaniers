import ContractForge
open ContractForge

-- 3.3.2/S7: Microprocessor software in particular tends to contain hardware specific software, though one should try to keep it as hardware independent as possible, isolating different software layers.

-- L0 spec

structure Input where
  initCode : String
  opCode   : String
  deriving DecidableEq, Repr

structure Output where
  result   : String
  hardware : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.initCode ≠ "" ∧ i.opCode ≠ ""
  post := fun i o => (o.hardware = "hardware-specific-code" ↔ i.initCode = "hardware-specific-code") ∧
                     o.result = i.opCode

example : Spec.pre { initCode := "hardware-specific-code", opCode := "operation-code" } ∧
          Spec.post { initCode := "hardware-specific-code", opCode := "operation-code" }
                    { result := "operation-code", hardware := "hardware-specific-code" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { result := x.opCode,
    hardware := if x.initCode = "hardware-specific-code" then "hardware-specific-code" else "default-hardware" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
