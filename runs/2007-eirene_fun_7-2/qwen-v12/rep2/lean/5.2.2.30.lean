import ContractForge
open ContractForge

-- 5.2.2.30: 5.2.2.30 At any time during the call, the lead driver shall be able to remove a member of the group. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure GroupMember where
  name : String
  deriving DecidableEq, Repr

structure Input where
  leadDriver : String
  members    : List GroupMember
  deriving DecidableEq, Repr

structure Output where
  leadDriver : String
  members    : List GroupMember
  removed    : GroupMember
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.leadDriver ≠ ""
  post := fun i o => o.leadDriver = i.leadDriver ∧
                     o.members.length = i.members.length - 1 ∧
                     ∃ m ∈ i.members, m = o.removed ∧
                     ∀ m ∈ o.members, m ∈ i.members ∧ m ≠ o.removed

example : Spec.pre { leadDriver := "Alice", members := [{ name := "Bob" }, { name := "Charlie" }] } ∧
          Spec.post { leadDriver := "Alice", members := [{ name := "Bob" }, { name := "Charlie" }] }
                     { leadDriver := "Alice", members := [{ name := "Bob" }], removed := { name := "Charlie" } } := by
  unfold Spec; decide
