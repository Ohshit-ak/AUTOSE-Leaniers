import ContractForge
open ContractForge

-- 5.2.2.74: 5.2.2.74 The driver shall be able to terminate communications (voice or data) by selecting another call. (M) Forward calls to driver handheld
-- compiles: True · rejects_bad_example: True · checked: True

structure Call where
  id : Nat
  status : String
  deriving DecidableEq, Repr

structure Input where
  calls : List Call
  selectedCall : Nat
  deriving DecidableEq, Repr

structure Output where
  calls : List Call
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.selectedCall < i.calls.length
  post := fun i o => o.calls = i.calls.map (fun c =>
    if c.id = i.selectedCall then
      { c with status := "terminated" }
    else
      c)

example : Spec.pre { calls := [{ id := 1, status := "active" }, { id := 2, status := "active" }]
                    , selectedCall := 1 } ∧
          Spec.post { calls := [{ id := 1, status := "active" }, { id := 2, status := "active" }]
                      , selectedCall := 1 }
                    { calls := [{ id := 1, status := "terminated" }, { id := 2, status := "active" }] } := by
  unfold Spec; decide
