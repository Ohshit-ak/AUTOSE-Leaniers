import ContractForge
open ContractForge

-- 3.1.1/S1: Control information must be transferred, typically in the form of commands and replies from users, to telescope and instruments.
-- compiles: True · rejects_bad_example: True · checked: True

structure Command where
  type  : String
  params: List String
  deriving DecidableEq, Repr

structure Reply where
  success : Bool
  message : String
  deriving DecidableEq, Repr

structure Input where
  command : Command
  deriving DecidableEq, Repr

structure Output where
  reply   : Reply
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.command.type ≠ ""
  post := fun i o => o.reply.success = true ↔
                     (i.command.type = "move" ∧ i.command.params.length = 1) ∨
                     (i.command.type = "stop" ∧ i.command.params.length = 0) ∨
                     (i.command.type = "status" ∧ i.command.params.length = 0)

example : Spec.pre { command := { type := "move", params := ["10"] } } ∧
          Spec.post { command := { type := "move", params := ["10"] } }
                    { reply := { success := true, message := "Telescope is moving." } } := by
  unfold Spec; decide
