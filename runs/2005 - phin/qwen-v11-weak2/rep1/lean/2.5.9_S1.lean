import ContractForge
open ContractForge

-- 2.5.9/S1: Systems supporting OM must be able to receive, parse and process messages for countermeasures that have been administered.
-- compiles: True · rejects_bad_example: None · checked: True

structure Countermeasure where
  id      : Nat
  name    : String
  dosage  : Nat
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
    i.countermeasures.all (fun cm => ∃ cm' ∈ i.countermeasures, cm' = cm)

example : Spec.pre { countermeasures := [{ id := 1, name := "VaxA", dosage := 20 }] } ∧
          Spec.post { countermeasures := [{ id := 1, name := "VaxA", dosage := 20 }] }
                    { processed := true } := by
  unfold Spec; decide
