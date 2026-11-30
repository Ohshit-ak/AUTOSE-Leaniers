import ContractForge
open ContractForge

-- 11.4.4: 11.4.4 When operating with location dependent addressing, no manual action shall be required to update the system when a mobile moves between locations. (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  location : String
  mobile   : String
  deriving DecidableEq, Repr

structure Output where
  location : String
  mobile   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.location ≠ ""
  post := fun i o => o.location = i.location ∧ o.mobile = i.mobile

example : Spec.pre { location := "locationA", mobile := "mobile1" } ∧
          Spec.post { location := "locationA", mobile := "mobile1" }
                    { location := "locationA", mobile := "mobile1" } := by
  unfold Spec; decide
