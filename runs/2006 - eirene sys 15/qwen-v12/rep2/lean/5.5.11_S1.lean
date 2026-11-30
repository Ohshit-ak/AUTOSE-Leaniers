import ContractForge
open ContractForge

-- 5.5.11/S1: Stored number access shall be provided to initiate the following calls: (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  storedNumbers : List String
  deriving DecidableEq, Repr

structure Output where
  callInitiated : Bool
  callDetails   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.storedNumbers ≠ []
  post := fun i o => o.callInitiated = true ∧
                     (o.callDetails = i.storedNumbers.headD "")

example : Spec.pre { storedNumbers := ["1234567890"] } ∧
          Spec.post { storedNumbers := ["1234567890"] }
                    { callInitiated := true, callDetails := "1234567890" } := by
  unfold Spec; decide
