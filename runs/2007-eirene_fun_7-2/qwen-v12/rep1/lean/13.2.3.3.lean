import ContractForge
open ContractForge

-- 13.2.3.3: 13.2.3.3 The information shall be received by the same set of users who received the warning tone. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  warningToneUsers : List String
  informationUsers  : List String
  deriving DecidableEq, Repr

structure Output where
  informationUsers : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.warningToneUsers.Nodup
  post := fun i o => o.informationUsers = i.warningToneUsers

example : Spec.pre { warningToneUsers := ["user1", "user2"], informationUsers := [] } ∧
          Spec.post { warningToneUsers := ["user1", "user2"], informationUsers := [] }
                    { informationUsers := ["user1", "user2"] } := by
  unfold Spec; decide
