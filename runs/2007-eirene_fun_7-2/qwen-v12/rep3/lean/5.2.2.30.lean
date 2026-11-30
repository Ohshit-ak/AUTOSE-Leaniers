import ContractForge
open ContractForge

-- 5.2.2.30: 5.2.2.30 At any time during the call, the lead driver shall be able to remove a member of the group. (M)
-- compiles: False · rejects_bad_example: None · checked: False

structure GroupMember where
  name : String
  deriving DecidableEq, Repr

structure Input where
  members : List GroupMember
  removed : Option GroupMember
  deriving DecidableEq, Repr

structure Output where
  members : List GroupMember
  removed : Option GroupMember
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.removed = none
  post := fun i o => o.removed = i.removed ∨
                      (o.removed = some m ∧
                       ∃ m' ∈ i.members, m' = m ∧
                       o.members = i.members.filter (fun m' => m' ≠ m))

example : Spec.pre { members := [{ name := "Alice" }, { name := "Bob" }],
                     removed := none } ∧
          Spec.post { members := [{ name := "Alice" }, { name := "Bob" }],
                      removed := none }
                    { members := [{ name := "Alice" }, { name := "Bob" }],
                      removed := none } := by
  unfold Spec; decide

example : Spec.pre { members := [{ name := "Alice" }, { name := "Bob" }],
                     removed := none } ∧
          Spec.post { members := [{ name := "Alice" }, { name := "Bob" }],
                      removed := none }
                    { members := [{ name := "Alice" }],
                      removed := some { name := "Bob" } } := by
  unfold Spec; decide
