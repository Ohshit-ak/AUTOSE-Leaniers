import ContractForge
open ContractForge

-- 3.5.1: 3.5.1 Where fixed network users are involved in a group or broadcast call, fixed network users will be pre-defined and will not change during the course of the call. (I)
-- compiles: True · rejects_bad_example: None · checked: True

structure FixedUser where
  id : Nat
  deriving DecidableEq, Repr

structure Input where
  callParticipants : List FixedUser
  deriving DecidableEq, Repr

structure Output where
  callParticipants : List FixedUser
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callParticipants.Nodup
  post := fun i o => i.callParticipants = o.callParticipants

example : Spec.pre { callParticipants := [{ id := 1 }, { id := 2 }] } ∧
          Spec.post { callParticipants := [{ id := 1 }, { id := 2 }] }
                    { callParticipants := [{ id := 1 }, { id := 2 }] } := by
  unfold Spec; decide
