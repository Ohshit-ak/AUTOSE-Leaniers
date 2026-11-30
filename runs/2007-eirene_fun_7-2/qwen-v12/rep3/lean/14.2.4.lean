import ContractForge
open ContractForge

-- 14.2.4: 14.2.4 It shall be possible for all mobile members of the shunting group (except the driver) to transmit a link assurance signal. (M)
-- compiles: False · rejects_bad_example: None · checked: False

structure Member where
  id : Nat
  deriving DecidableEq, Repr

structure Input where
  members : List Member
  deriving DecidableEq, Repr

structure Output where
  transmitted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.members.length > 1
  post := fun i o => o.transmitted = true ∧
                     (∀ m ∈ i.members, m.id ≠ i.members[0].id → o.transmitted = true)

example : Spec.pre { members := [{ id := 1 }, { id := 2 }, { id := 3 }] } ∧
          Spec.post { members := [{ id := 1 }, { id := 2 }, { id := 3 }] }
                    { transmitted := true } := by
  unfold Spec; decide
