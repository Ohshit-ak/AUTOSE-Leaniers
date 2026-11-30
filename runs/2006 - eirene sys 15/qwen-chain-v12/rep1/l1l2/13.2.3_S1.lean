import ContractForge
open ContractForge

-- 13.2.3/S1: It shall be possible to configure Railway emergency group call areas to contain combinations of cells controlled by one or more MSC(s) within one or more network(s).

-- L0 spec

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
  emergencyAreas : List (List Cell)
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.networks.Nodup
  post := fun i o => 
    (∀ ea ∈ o.emergencyAreas, 
      ∃ n ∈ i.networks, 
      ∀ c ∈ ea, 
      ∃ m ∈ n.mscs, 
      ∃ c' ∈ m.cells, 
      c' = c) ∧
    o.emergencyAreas.Nodup ∧
    o.emergencyAreas ≠ []

example : Spec.pre { networks := [{ id := 1, mscs := [{ id := 1, cells := [{ id := 1 }]}]}] } ∧
          Spec.post { networks := [{ id := 1, mscs := [{ id := 1, cells := [{ id := 1 }]}]}] }
                    { emergencyAreas := [[{ id := 1 }]] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { emergencyAreas := x.networks.map (fun n => n.mscs.map (fun m => m.cells.map (fun c => c)))
  }
