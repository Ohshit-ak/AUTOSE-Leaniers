import ContractForge
open ContractForge

-- 3.3.1/S2: Given the large number of instruments, there can be many different stations which are active at the same time.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  stationId : Nat
  activeInstruments : List Nat
  allInstruments : List Nat
  deriving DecidableEq, Repr

structure Output where
  stationId : Nat
  activeInstruments : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.stationId < i.allInstruments.length
  post := fun i o => o.stationId = i.stationId ∧
                     o.activeInstruments = i.activeInstruments

example : Spec.pre { stationId := 5, activeInstruments := [10, 20, 30], allInstruments := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12] } ∧
          Spec.post { stationId := 5, activeInstruments := [10, 20, 30], allInstruments := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12] }
                    { stationId := 5, activeInstruments := [10, 20, 30] } := by
  unfold Spec; decide
