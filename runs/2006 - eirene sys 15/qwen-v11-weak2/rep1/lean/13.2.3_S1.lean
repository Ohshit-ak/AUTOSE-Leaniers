import ContractForge
open ContractForge

-- 13.2.3/S1: It shall be possible to configure Railway emergency group call areas to contain combinations of cells controlled by one or more MSC(s) within one or more network(s).
-- compiles: True · rejects_bad_example: None · checked: True

structure Cell where
  id : Nat
  deriving DecidableEq, Repr

structure Msc where
  id : Nat
  cells : List Cell
  deriving DecidableEq, Repr

structure Network where
  id : Nat
  mscs : List Msc
  deriving DecidableEq, Repr

structure Input where
  network : Network
  deriving DecidableEq, Repr

structure Output where
  network : Network
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.network.mscs.length > 0
  post := fun i o => o.network = i.network ∧
                     (o.network.mscs.length = i.network.mscs.length ∧
                      ∀ msc ∈ o.network.mscs, 
                        ∃ i_msc ∈ i.network.mscs, msc.id = i_msc.id ∧
                        (msc.cells.length = i_msc.cells.length ∧
                         ∀ cell ∈ msc.cells, 
                           ∃ i_cell ∈ i_msc.cells, cell.id = i_cell.id))

example : Spec.pre { network := { id := 1, mscs := [{ id := 1, cells := [{ id := 1 }] }] } } ∧
          Spec.post { network := { id := 1, mscs := [{ id := 1, cells := [{ id := 1 }] }] } }
                    { network := { id := 1, mscs := [{ id := 1, cells := [{ id := 1 }] }] } } := by
  unfold Spec; decide
