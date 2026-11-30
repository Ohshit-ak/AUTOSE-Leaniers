import ContractForge
open ContractForge

-- 10.4.1: 10.4.1 A mobile may be a member of a number of groups. It shall be possible to activate or deactivate the mobiles subscription to these groups. (M)
-- compiles: True · rejects_bad_example: None · checked: False

structure Mobile where
  id : Nat
  deriving DecidableEq, Repr

structure Group where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure Input where
  mobiles : List Mobile
  groups  : List Group
  active  : List Nat -- active groups for the mobile
  deriving DecidableEq, Repr

structure Output where
  mobiles : List Mobile
  groups  : List Group
  active  : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.active.length ≤ i.groups.length
  post := fun i o => o.mobiles = i.mobiles ∧
                     o.groups = i.groups ∧
                     o.active = i.active

example : Spec.pre { mobiles := [{ id := 1 }, { id := 2 }],
                     groups := [{ id := 1, name := "Group1" }, { id := 2, name := "Group2" }],
                     active := [1] } ∧
          Spec.post { mobiles := [{ id := 1 }, { id := 2 }],
                      groups := [{ id := 1, name := "Group1" }, { id := 2, name := "Group2" }],
                      active := [1] }
                    { mobiles := [{ id := 1 }, { id := 2 }],
                      groups := [{ id := 1, name := "Group1" }, { id := 2, name := "Group2" }],
                      active := [1] } := by
  unfold Spec; decide
