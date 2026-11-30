import ContractForge
open ContractForge

-- 5.2.2.62: 5.2.2.62 The Cab radio system shall be able to receive incoming text messages (see section 12 for details). (M) Enter/leave shunting mode
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  shuntingMode : Bool
  message      : String
  deriving DecidableEq, Repr

structure Output where
  shuntingMode : Bool
  message      : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.message ≠ ""
  post := fun i o => o.shuntingMode = i.shuntingMode ∧
                     (o.message = i.message ↔ i.shuntingMode = true)

example : Spec.pre { shuntingMode := true, message := "Shunting mode activated" } ∧
          Spec.post { shuntingMode := true, message := "Shunting mode activated" }
                    { shuntingMode := true, message := "Shunting mode activated" } := by
  unfold Spec; decide
