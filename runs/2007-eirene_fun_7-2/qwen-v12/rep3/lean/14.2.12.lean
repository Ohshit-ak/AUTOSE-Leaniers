import ContractForge
open ContractForge

-- 14.2.12: 14.2.12 It shall be possible for all shunting drivers and shunting group members to receive a shunting emergency call from any equipment capable of taking part in shunting communications. The shunting emergency call shall cause the audible link assurance signal to be interrupted. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  driverId   : Nat
  groupId    : Nat
  emergency  : Bool
  deriving DecidableEq, Repr

structure Output where
  interrupted : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.emergency = true
  post := fun i o => o.interrupted = true

example : Spec.pre { driverId := 1, groupId := 2, emergency := true } ∧
          Spec.post { driverId := 1, groupId := 2, emergency := true }
                    { interrupted := true } := by
  unfold Spec; decide
