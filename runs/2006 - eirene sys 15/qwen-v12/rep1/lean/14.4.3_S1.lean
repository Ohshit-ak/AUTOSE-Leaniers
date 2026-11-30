import ContractForge
open ContractForge

-- 14.4.3/S1: The terminal application shall prevent members of a dedicated shunting team from initiating a new call (unless they are registered as shunting team leader and have left shunting mode using the "maintain group call" function described in 14.2.4).
-- compiles: True · rejects_bad_example: True · checked: True

structure Member where
  isShuntingTeamLeader : Bool
  isInShuntingMode     : Bool
  deriving DecidableEq, Repr

structure Input where
  isShuntingTeamLeader : Bool
  isInShuntingMode     : Bool
  initiatingCall       : Bool
  initInShuntingMode   : Bool
  deriving DecidableEq, Repr

structure Output where
  canInitiateCall : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.isShuntingTeamLeader ∨ ¬i.initiatingCall
  post := fun i o => o.canInitiateCall = true ↔
    (i.isShuntingTeamLeader ∧ ¬i.initInShuntingMode) ∨
    (¬i.isShuntingTeamLeader ∧ i.initiatingCall)

example : Spec.pre { isShuntingTeamLeader := false, isInShuntingMode := true, initiatingCall := false, initInShuntingMode := true } ∧
          Spec.post { isShuntingTeamLeader := false, isInShuntingMode := true, initiatingCall := false, initInShuntingMode := true }
                    { canInitiateCall := false } := by
  unfold Spec; decide
