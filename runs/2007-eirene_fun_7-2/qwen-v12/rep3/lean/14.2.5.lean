import ContractForge
open ContractForge

-- 14.2.5: 14.2.5 Within the shunting group, it shall be possible for only one member of the group to transmit the link assurance signal at any time. (M)
-- compiles: False · rejects_bad_example: None · checked: False

structure ShuntingGroup where
  members : List String
  transmitting : Option String
  deriving DecidableEq, Repr

structure Input where
  group : ShuntingGroup
  deriving DecidableEq, Repr

structure Output where
  group : ShuntingGroup
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.group.transmitting = none
  post := fun i o => o.group.transmitting = i.group.transmitting ∧
                     (o.group.transmitting = some m ↔
                      ∃ m ∈ i.group.members, i.group.transmitting = none ∧ m = o.group.transmitting)

example : Spec.pre { group := { members := ["Alice", "Bob", "Charlie"], transmitting := none } } ∧
          Spec.post { group := { members := ["Alice", "Bob", "Charlie"], transmitting := none } }
                     { group := { members := ["Alice", "Bob", "Charlie"], transmitting := some "Alice" } } := by
  unfold Spec; decide
