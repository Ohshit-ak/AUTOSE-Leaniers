import ContractForge
open ContractForge

-- 2.7.1/S6: The initial implementation of the automatic sequencer will operate in a "pass through"mode where all commands are accepted and transmitted with minimal checking and delay.

-- L0 spec

structure Command where
  content : String
  deriving DecidableEq, Repr

structure Input where
  commands : List Command
  deriving DecidableEq, Repr

structure Output where
  transmitted : List Command
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.commands.Nodup
  post := fun i o => o.transmitted = i.commands

example : Spec.pre { commands := [{ content := "start" }, { content := "stop" }] } ∧
          Spec.post { commands := [{ content := "start" }, { content := "stop" }] }
                    { transmitted := [{ content := "start" }, { content := "stop" }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { transmitted := x.commands }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
