import ContractForge
open ContractForge

-- 2.5/S1: SYSTEM INTEGRATION AND DATA EXCHANGE Systems integration requirements specific to systems supporting OM are included in the section below and describe the types of data that OM should be able to send and receive.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  cases : List String
  deriving DecidableEq, Repr

structure Output where
  cases : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cases.Nodup
  post := fun i o => o.cases = i.cases

example : Spec.pre { cases := ["C1", "C2"] } ∧
          Spec.post { cases := ["C1", "C2"] } { cases := ["C1", "C2"] } := by
  unfold Spec; decide
