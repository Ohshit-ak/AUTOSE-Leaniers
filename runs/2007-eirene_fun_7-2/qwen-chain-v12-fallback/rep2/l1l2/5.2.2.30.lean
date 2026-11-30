import ContractForge
open ContractForge

-- 5.2.2.30: 5.2.2.30 At any time during the call, the lead driver shall be able to remove a member of the group. (M)

-- L0 spec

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

-- L1 architecture (mode=single-fallback, success=True)

-- not split (the two-component split failed): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { leadDriver := x.leadDriver,
    members := x.members.drop 0, -- remove one member, for example the first one
    removed := x.members[0] } -- the removed member is the first one in the list
