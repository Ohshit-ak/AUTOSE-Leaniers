import ContractForge
open ContractForge

-- 9.2.3/S1: All Train Function Numbers and their associated MSISDN numbers shall be stored in the same routing database, which is the database of the GSM-R network in which the train is currently operating.
-- compiles: True · rejects_bad_example: True · checked: True

structure TrainFunctionNumber where
  number : Nat
  msisdn : String
  deriving DecidableEq, Repr

structure RoutingDatabase where
  entries : List TrainFunctionNumber
  deriving DecidableEq, Repr

structure Input where
  currentNetwork : String
  entries        : List TrainFunctionNumber
  deriving DecidableEq, Repr

structure Output where
  entries : List TrainFunctionNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.currentNetwork ≠ ""
  post := fun i o => o.entries.Nodup ∧
                     (∀ fn ∈ o.entries, ∃ e ∈ i.entries, fn.number = e.number ∧ fn.msisdn = e.msisdn) ∧
                     (o.entries.length > 0 ↔ i.entries.length > 0)

example : Spec.pre { currentNetwork := "network1", entries := [{ number := 1, msisdn := "1234567890" }] } ∧
          Spec.post { currentNetwork := "network1", entries := [{ number := 1, msisdn := "1234567890" }] }
                    { entries := [{ number := 1, msisdn := "1234567890" }] } := by
  unfold Spec; decide
