import ContractForge
open ContractForge

-- 2.7.1/S6: The initial implementation of the automatic sequencer will operate in a "pass through"mode where all commands are accepted and transmitted with minimal checking and delay.
-- compiles: True · rejects_bad_example: None · checked: True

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
