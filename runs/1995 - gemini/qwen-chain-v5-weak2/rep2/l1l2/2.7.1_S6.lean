import ContractForge
open ContractForge

-- 2.7.1/S6: The initial implementation of the automatic sequencer will operate in a "pass through"mode where all commands are accepted and transmitted with minimal checking and delay.

-- L0 spec

structure Input where
  command : String
  deriving DecidableEq, Repr

structure Output where
  accepted : Bool
  transmitted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => True
  post := fun i o => o.accepted = true ∧
                     (o.transmitted = true ↔ i.command ≠ "")

example : Spec.pre { command := "start" } ∧
          Spec.post { command := "start" }
                    { accepted := true, transmitted := true } := by
  unfold Spec; decide

example : Spec.pre { command := "" } ∧
          Spec.post { command := "" }
                    { accepted := true, transmitted := false } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { accepted := true,
    transmitted := decide (x.command ≠ "") }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
