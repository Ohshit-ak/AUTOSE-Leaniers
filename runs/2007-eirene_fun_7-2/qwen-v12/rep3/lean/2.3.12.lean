import ContractForge
open ContractForge

-- 2.3.12: 2.3.12 Where fax functionality is provided, it shall be possible to interrupt the fax to make or receive a high priority voice or data call. (M) Train control applications
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  priority : Nat
  isVoice  : Bool
  isFax    : Bool
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  deriving DecidableEq, Repr

structure Output where
  calls : List Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.calls.length > 0
  post := fun i o => o.calls.length = i.calls.length ∧
                     (∀ c ∈ i.calls, c.isFax →
                       ∃ c' ∈ o.calls, c'.priority > c.priority ∧
                       (c'.isVoice = true ∨ c'.isVoice = false ∧ c'.isFax = false))

example : Spec.pre { calls := [{ priority := 1, isVoice := false, isFax := true },
                                { priority := 2, isVoice := true, isFax := false }] } ∧
          Spec.post { calls := [{ priority := 1, isVoice := false, isFax := true },
                                 { priority := 2, isVoice := true, isFax := false }] }
                    { calls := [{ priority := 2, isVoice := true, isFax := false },
                                { priority := 1, isVoice := false, isFax := true }] } := by
  unfold Spec; decide
