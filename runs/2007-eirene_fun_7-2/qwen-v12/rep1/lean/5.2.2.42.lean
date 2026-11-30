import ContractForge
open ContractForge

-- 5.2.2.42: 5.2.2.42 The Cab radio shall be capable of being used as a standard telephone, such that the driver is able to call any valid number subject to pre-defined call restrictions. The call may be initiated by: (M) selection from a pre-defined list (up to 99 entries); direct dialling a subscriber number; calling a functional number. Receive incoming point-to-point voice call
-- compiles: True · rejects_bad_example: None · checked: True

structure Input where
  callType : String
  number   : String
  entries  : List String
  deriving DecidableEq, Repr

structure Output where
  callInitiated : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.callType ∈ ["entry", "dial", "functional"] ∧ i.number ≠ "" ∧ i.entries.length ≤ 99
  post := fun i o => (o.callInitiated = true ↔
    (i.callType = "entry" → ∃ n ∈ i.entries, n = i.number) ∨
    (i.callType = "dial" → i.number ≠ "") ∨
    (i.callType = "functional" → i.number = "functionalNumber"))

example : Spec.pre { callType := "entry", number := "123456789", entries := ["123456789", "987654321"] } ∧
          Spec.post { callType := "entry", number := "123456789", entries := ["123456789", "987654321"] }
                    { callInitiated := true } := by
  unfold Spec; decide
