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
  pre  := fun i => i.groups.length ≤ 4
  post := fun i o => o.cabId = i.cabId ∧
                     (o.groups = ["Railway emergency call"] ∨
                      o.groups.contains "all train drivers" ∨
                      o.groups.contains "shunting team" ∨
                      o.groups.contains "trackside worker")

example : Spec.pre { cabId := 123, groups := ["Railway emergency call", "all train drivers"] } ∧
          Spec.post { cabId := 123, groups := ["Railway emergency call", "all train drivers"] }
                    { cabId := 123, groups := ["Railway emergency call", "all train drivers"] } := by
  unfold Spec; decide
