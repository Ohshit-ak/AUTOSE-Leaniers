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
  accepted : Bool
  transmitted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.commands.length > 0
  post := fun i o => o.accepted = true ∧
                     o.transmitted = true ∧
                     o.accepted = i.commands.any (fun c => c.content ≠ "") ∧
                     o.transmitted = i.commands.any (fun c => c.content ≠ "")

example : Spec.pre { commands := [{ content := "start" }, { content := "stop" }] } ∧
          Spec.post { commands := [{ content := "start" }, { content := "stop" }] }
                    { accepted := true, transmitted := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { accepted := x.commands.any (fun c => c.content ≠ ""),
    transmitted := x.commands.any (fun c => c.content ≠ "") }
