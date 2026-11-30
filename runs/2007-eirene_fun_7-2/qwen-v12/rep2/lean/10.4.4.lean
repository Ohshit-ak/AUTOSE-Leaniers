import ContractForge
open ContractForge

-- 10.4.4: 10.4.4 In order to provide interoperability, Cab radios will be members of a number of standard groups: Railway emergency call; (M) all train drivers; (M) shunting team; (M) trackside worker. (O)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  cabId : Nat
  groups : List String
  deriving DecidableEq, Repr

structure Output where
  cabId : Nat
  groups : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cabId ≠ 0
  post := fun i o => o.cabId = i.cabId ∧
                     (o.groups = i.groups ∨
                      (i.groups.contains "Railway emergency call" ∧
                       i.groups.contains "all train drivers" ∧
                       i.groups.contains "shunting team" ∧
                       i.groups.contains "trackside worker"))

example : Spec.pre { cabId := 1, groups := ["Railway emergency call", "all train drivers", "shunting team", "trackside worker"] } ∧
          Spec.post { cabId := 1, groups := ["Railway emergency call", "all train drivers", "shunting team", "trackside worker"] }
                    { cabId := 1, groups := ["Railway emergency call", "all train drivers", "shunting team", "trackside worker"] } := by
  unfold Spec; decide
