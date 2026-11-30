import ContractForge
open ContractForge

-- 4/access-module/R10: Any access to cases, and all other activities involving the cases and related documents or data should also need to be stored in the audit trail to ensure legal admissibility and to assist in data recovery.
-- compiles: True · rejects_bad_example: None · checked: False

structure Input where
  activity : String
  data     : String
  timestamp : Nat  -- timestamp in seconds
  deriving DecidableEq, Repr

structure Output where
  activity : String
  data     : String
  timestamp : Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.activity = i.activity ∧
                     o.data = i.data ∧
                     o.timestamp = i.timestamp

example : Spec.pre { activity := "access", data := "case123", timestamp := 1628371200 } ∧
          Spec.post { activity := "access", data := "case123", timestamp := 1628371200 }
                    { activity := "access", data := "case123", timestamp := 1628371200 } := by
  unfold Spec; decide
