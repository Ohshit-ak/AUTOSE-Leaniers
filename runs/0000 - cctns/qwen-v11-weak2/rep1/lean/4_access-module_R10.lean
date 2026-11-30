import ContractForge
open ContractForge

-- 4/access-module/R10: Any access to cases, and all other activities involving the cases and related documents or data should also need to be stored in the audit trail to ensure legal admissibility and to assist in data recovery.
-- compiles: False · rejects_bad_example: None · checked: False

structure Case where
  id       : Nat
  title    : String
  status   : String
  deriving DecidableEq, Repr

structure Input where
  cases    : List Case
  activity : String
  deriving DecidableEq, Repr

structure Output where
  cases    : List Case
  activity : String
  audit    : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => o.cases = i.cases ∧
                     o.activity = i.activity ∧
                     o.audit = i.activity ++ " at " ++ (i.cases.map (fun c => c.title)).join ", "

example : Spec.pre { cases := [{ id := 1, title := "Case A", status := "Open" }],
                     activity := "Viewed" } ∧
          Spec.post { cases := [{ id := 1, title := "Case A", status := "Open" }],
                      activity := "Viewed",
                      audit := "Viewed at Case A" }
                    { cases := [{ id := 1, title := "Case A", status := "Open" }],
                      activity := "Viewed",
                      audit := "Viewed at Case A" } := by
  unfold Spec; decide
