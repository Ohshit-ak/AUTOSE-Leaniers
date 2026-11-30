import ContractForge
open ContractForge

-- 10.4.2: 10.4.2 Activating a group on the mobile shall allow a user to receive a call from that group. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Group where
  name : String
  deriving DecidableEq, Repr

structure Input where
  groups   : List Group
  userId   : Nat
  groupName : String
  deriving DecidableEq, Repr

structure Output where
  receivedCall : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.groupName ≠ ""
  post := fun i o => (o.receivedCall = true ↔
    ∃ g ∈ i.groups, g.name = i.groupName)

example : Spec.pre { groups := [{ name := "GroupA" }, { name := "GroupB" }],
                     userId := 1, groupName := "GroupA" } ∧
          Spec.post { groups := [{ name := "GroupA" }, { name := "GroupB" }],
                      userId := 1, groupName := "GroupA" }
                    { receivedCall := true } := by
  unfold Spec; decide
