import ContractForge
open ContractForge

-- 2.3.12: 2.3.12 Where fax functionality is provided, it shall be possible to interrupt the fax to make or receive a high priority voice or data call. (M) Train control applications
-- compiles: True · rejects_bad_example: None · checked: False

structure Call where
  type : String
  priority : Nat
  duration : Nat
  deriving DecidableEq, Repr

structure Fax where
  status : String
  duration : Nat
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  faxes : List Fax
  deriving DecidableEq, Repr

structure Output where
  calls : List Call
  faxes : List Fax
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.calls.length > 0 ∧ i.faxes.length > 0
  post := fun i o =>
    (∀ c ∈ o.calls, c ∈ i.calls ∧ c.priority = 1) ∧
    (∀ f ∈ o.faxes, f ∈ i.faxes ∧ f.status = "interrupted") ∧
    o.calls.length = i.calls.length ∧
    o.faxes.length = i.faxes.length

example : Spec.pre { calls := [{ type := "voice", priority := 1, duration := 10 }, { type := "data", priority := 2, duration := 5 }],
                     faxes := [{ status := "active", duration := 20 }, { status := "active", duration := 30 }] } ∧
          Spec.post { calls := [{ type := "voice", priority := 1, duration := 10 }],
                      faxes := [{ status := "interrupted", duration := 20 }] }
                    { calls := [{ type := "voice", priority := 1, duration := 10 }],
                      faxes := [{ status := "interrupted", duration := 20 }] } := by
  unfold Spec; decide
