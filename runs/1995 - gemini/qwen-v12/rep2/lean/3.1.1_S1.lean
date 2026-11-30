import ContractForge
open ContractForge

-- 3.1.1/S1: Control information must be transferred, typically in the form of commands and replies from users, to telescope and instruments.
-- compiles: True · rejects_bad_example: True · checked: True

structure Command where
  type : String
  data : String
  deriving DecidableEq, Repr

structure Reply where
  status : String
  message : String
  deriving DecidableEq, Repr

structure Input where
  command : Command
  deriving DecidableEq, Repr

structure Output where
  reply : Reply
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.command.type ≠ ""
  post := fun i o => o.reply.status = "success" ↔
    (i.command.type = "control" ∧ i.command.data ≠ "")

example : Spec.pre { command := { type := "control", data := "focus" } } ∧
          Spec.post { command := { type := "control", data := "focus" } }
                    { reply := { status := "success", message := "Focus command executed" } } := by
  unfold Spec; decide
