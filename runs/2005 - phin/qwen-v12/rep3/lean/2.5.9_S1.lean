import ContractForge
open ContractForge

-- 2.5.9/S1: Systems supporting OM must be able to receive, parse and process messages for countermeasures that have been administered.
-- compiles: True · rejects_bad_example: None · checked: True

structure Countermeasure where
  id     : Nat
  name   : String
  dose   : Nat
  status : String
  deriving DecidableEq, Repr

structure Message where
  countermeasures : List Countermeasure
  deriving DecidableEq, Repr

structure Input where
  countermeasures : List Countermeasure
  deriving DecidableEq, Repr

structure Output where
  processed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.countermeasures.Nodup
  post := fun i o => o.processed = true ↔
    i.countermeasures.all (fun cm => cm.status = "administered")

example : Spec.pre { countermeasures := [{ id := 1, name := "VaxA", dose := 2, status := "administered" }, { id := 2, name := "VaxB", dose := 1, status := "not administered" }] } ∧ Spec.post { countermeasures := [{ id := 1, name := "VaxA", dose := 2, status := "administered" }, { id := 2, name := "VaxB", dose := 1, status := "not administered" }] } { processed := false } := by
  unfold Spec; decide
