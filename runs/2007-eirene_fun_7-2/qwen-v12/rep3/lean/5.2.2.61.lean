import ContractForge
open ContractForge

-- 5.2.2.61: 5.2.2.61 For group or broadcast calls, a means to leave the call without terminating the call shall be provided. (M) Receive text messages
-- compiles: False · rejects_bad_example: None · checked: False

structure CallMember where
  id : Nat
  deriving DecidableEq, Repr

structure Call where
  members : List CallMember
  deriving DecidableEq, Repr

structure Input where
  call : Call
  deriving DecidableEq, Repr

structure Output where
  call : Call
  left : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.call.members.length > 0
  post := fun i o => (o.left = true ↔
    ∃ m ∈ i.call.members, m.id = i.call.members.head.id) ∧
    o.call = i.call

example : Spec.pre { call := { members := [{ id := 1 }, { id := 2 }] } } ∧
          Spec.post { call := { members := [{ id := 1 }, { id := 2 }] } }
                    { left := true, call := { members := [{ id := 1 }, { id := 2 }] } } := by
  unfold Spec; decide
