import ContractForge
open ContractForge

-- 13.2.3/S1: It shall be possible to configure Railway emergency group call areas to contain combinations of cells controlled by one or more MSC(s) within one or more network(s).
-- compiles: False · rejects_bad_example: None · checked: False

structure Cell where
  id : Nat
  deriving DecidableEq, Repr

structure MSC where
  id : Nat
  cells : List Cell
  deriving DecidableEq, Repr

structure Network where
  id : Nat
  mscs : List MSC
  deriving DecidableEq, Repr

structure Input where
  networks : List Network
  deriving DecidableEq, Repr

structure Output where
  groups : List Network
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.networks ≠ []
  post := fun i o => o.groups.length ≤ i.networks.length ∧
                     (∀ g ∈ o.groups, g ∈ i.networks ∧
                      g.mscs.all (fun msc => msc.cells.all (fun cell => cell ∈ g.mscs.head.cells)))

example : Spec.pre { networks := [{ id := 1, mscs := [{ id := 1, cells := [{ id := 1 }] }] }] } ∧
          Spec.post { networks := [{ id := 1, mscs := [{ id := 1, cells := [{ id := 1 }] }] }] }
                    { groups := [{ id := 1, mscs := [{ id := 1, cells := [{ id := 1 }] }] }] } := by
  unfold Spec; decide
