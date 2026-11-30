import ContractForge
open ContractForge

-- 14.4.3/S1: The terminal application shall prevent members of a dedicated shunting team from initiating a new call (unless they are registered as shunting team leader and have left shunting mode using the "maintain group call" function described in 14.2.4).
-- compiles: True · rejects_bad_example: None · checked: False

structure Member where
  name : String
  isShuntingTeamLeader : Bool
  inShuntingMode : Bool
  deriving DecidableEq, Repr

structure Input where
  members : List Member
  initiatingCall : Bool
  deriving DecidableEq, Repr

structure Output where
  allowed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.initiatingCall = true
  post := fun i o => o.allowed = false ∧
                     (o.allowed = true ↔
                      ∃ m ∈ i.members, m.isShuntingTeamLeader ∧ ¬m.inShuntingMode)

example : Spec.pre { members := [], initiatingCall := true } ∧ Spec.post { members := [], initiatingCall := true } { allowed := false } := by
  unfold Spec; decide
