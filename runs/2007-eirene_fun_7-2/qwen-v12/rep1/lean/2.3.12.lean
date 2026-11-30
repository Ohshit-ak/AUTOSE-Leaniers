import ContractForge
open ContractForge

-- 2.3.12: 2.3.12 Where fax functionality is provided, it shall be possible to interrupt the fax to make or receive a high priority voice or data call. (M) Train control applications
-- compiles: True · rejects_bad_example: None · checked: False

structure Call where
  priority : Nat
  isFAX   : Bool
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  deriving DecidableEq, Repr

structure Output where
  calls : List Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.calls.length > 0
  post := fun i o => 
    (∀ c ∈ o.calls, c ∈ i.calls ∧
      (c.priority = 1 ∧ c.isFAX = true →
        ∃ c' ∈ i.calls, c'.priority = 0 ∧ c' ≠ c ∧
        (o.calls.contains c' ↔ o.calls.contains c')))

example : Spec.pre { calls := [{ priority := 1, isFAX := true },
                                { priority := 0, isFAX := false }] } ∧
          Spec.post { calls := [{ priority := 1, isFAX := true },
                                 { priority := 0, isFAX := false }] }
                    { calls := [{ priority := 1, isFAX := true },
                                { priority := 0, isFAX := false }] } := by
  unfold Spec; decide
