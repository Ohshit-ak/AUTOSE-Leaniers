import ContractForge
open ContractForge

-- 13.2.3/S1: It shall be possible to configure Railway emergency group call areas to contain combinations of cells controlled by one or more MSC(s) within one or more network(s).
-- compiles: True · rejects_bad_example: None · checked: False

structure Cell where
  id : Nat
  msc : Nat
  deriving DecidableEq, Repr

structure Msc where
  id : Nat
  network : Nat
  cells : List Cell
  deriving DecidableEq, Repr

structure Input where
  cells : List Cell
  mscs : List Msc
  deriving DecidableEq, Repr

structure Output where
  cells : List Cell
  mscs : List Msc
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cells.Nodup ∧ i.mscs.Nodup
  post := fun i o => o.cells = i.cells ∧ o.mscs = i.mscs

example : Spec.pre { cells := [{ id := 1, msc := 101 }, { id := 2, msc := 102 }],
                     mscs := [{ id := 101, network := 1, cells := [{ id := 1, msc := 101 }] },
                              { id := 102, network := 1, cells := [{ id := 2, msc := 102 }] }] } ∧
          Spec.post { cells := [{ id := 1, msc := 101 }, { id := 2, msc := 102 }],
                      mscs := [{ id := 101, network := 1, cells := [{ id := 1, msc := 101 }] },
                               { id := 102, network := 1, cells := [{ id := 2, msc := 102 }] }] }
                    { cells := [{ id := 1, msc := 101 }, { id := 2, msc := 102 }],
                      mscs := [{ id := 101, network := 1, cells := [{ id := 1, msc := 101 }] },
                               { id := 102, network := 1, cells := [{ id := 2, msc := 102 }] }] } := by
  unfold Spec; decide
