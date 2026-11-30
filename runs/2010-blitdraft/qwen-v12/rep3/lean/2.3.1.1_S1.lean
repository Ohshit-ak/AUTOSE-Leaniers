import ContractForge
open ContractForge

-- 2.3.1.1/S1: The Project Team shall schedule updates to the production environment only on Tuesdays between 7pm and 7am.
-- compiles: False · rejects_bad_example: None · checked: False

structure Input where
  dayOfWeek : Nat
  hourOfDay : Nat
  minute    : Nat
  deriving DecidableEq, Repr

structure Output where
  updateScheduled : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.dayOfWeek = 2 ∧ 19 ≤ i.hourOfDay ∧ i.hourOfDay < 7
  post := fun i o => o.updateScheduled = true ↔
                     (i.dayOfWeek = 2 ∧ 19 ≤ i.hourOfDay ∧ i.hourOfDay < 7)

example : Spec.pre { dayOfWeek := 2, hourOfDay := 19, minute := 0 } ∧
          Spec.post { dayOfWeek := 2, hourOfDay := 19, minute := 0 }
                    { updateScheduled := true } := by
  unfold Spec; decide
