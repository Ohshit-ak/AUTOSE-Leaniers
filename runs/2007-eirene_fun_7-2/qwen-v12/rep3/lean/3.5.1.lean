import ContractForge
open ContractForge

-- 3.5.1: 3.5.1 Where fixed network users are involved in a group or broadcast call, fixed network users will be pre-defined and will not change during the course of the call. (I)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  fixedNetworkUsers : List String
  deriving DecidableEq, Repr

structure Output where
  fixedNetworkUsers : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => i.fixedNetworkUsers = o.fixedNetworkUsers

example : Spec.pre { fixedNetworkUsers := ["user1", "user2"] } ∧
          Spec.post { fixedNetworkUsers := ["user1", "user2"] }
                    { fixedNetworkUsers := ["user1", "user2"] } := by
  unfold Spec; decide
