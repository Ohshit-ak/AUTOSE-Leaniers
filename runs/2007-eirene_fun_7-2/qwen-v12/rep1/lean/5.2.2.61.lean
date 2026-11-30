import ContractForge
open ContractForge

-- 5.2.2.61: 5.2.2.61 For group or broadcast calls, a means to leave the call without terminating the call shall be provided. (M) Receive text messages
-- compiles: True · rejects_bad_example: None · checked: True

structure CallMember where
  name : String
  deriving DecidableEq, Repr

structure Call where
  members : List CallMember
  deriving DecidableEq, Repr

structure Input where
  call : Call
  left : Bool
  deriving DecidableEq, Repr

structure Output where
  call : Call
  left : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.call.members.length > 0
  post := fun i o => (o.left = true ↔
    ∃ m ∈ i.call.members, m.name = "driver" ∧
    (∃ m ∈ i.call.members, m.name = "driver" → o.call = i.call)) ∧
    o.call.members.length = i.call.members.length ∧
    (o.left = false → o.call = i.call)

example : Spec.pre { call := { members := [{ name := "driver" }, { name := "passenger" }] },
                     left := true } ∧
          Spec.post { call := { members := [{ name := "driver" }, { name := "passenger" }] },
                      left := true } { call := { members := [{ name := "driver" }, { name := "passenger" }] },
                                         left := true } := by
  unfold Spec; decide
