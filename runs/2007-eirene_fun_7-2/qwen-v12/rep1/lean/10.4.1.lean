import ContractForge
open ContractForge

-- 10.4.1: 10.4.1 A mobile may be a member of a number of groups. It shall be possible to activate or deactivate the mobiles subscription to these groups. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  mobileId : Nat
  groups   : List Nat
  deriving DecidableEq, Repr

structure Output where
  mobileId : Nat
  groups   : List Nat
  active   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.groups.Nodup
  post := fun i o => o.mobileId = i.mobileId ∧
                     o.groups = i.groups ∧
                     (o.active = true ↔ i.groups.Nodup ∧ 0 < o.groups.length)

example : Spec.pre { mobileId := 1, groups := [10, 20] } ∧
          Spec.post { mobileId := 1, groups := [10, 20] }
                    { mobileId := 1, groups := [10, 20], active := true } := by
  unfold Spec; decide
