import ContractForge
open ContractForge

-- 3.2.1.4.3/S2: The selected block can' mt ove near other blocks at least 0.05x from the others blocks.

-- L0 spec

structure Block where
  position : Nat
  deriving DecidableEq, Repr

structure Input where
  selectedBlock : Block
  otherBlocks   : List Block
  distance      : Nat
  deriving DecidableEq, Repr

structure Output where
  selectedBlock : Block
  otherBlocks   : List Block
  accepted      : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.distance ≥ 5
  post := fun i o => (o.accepted = true ↔
    ∀ other ∈ i.otherBlocks, i.selectedBlock.position + 5 ≤ other.position ∨
    other.position + 5 ≤ i.selectedBlock.position)

example : Spec.pre { selectedBlock := { position := 10 }, otherBlocks := [{ position := 15 }],
                     distance := 10 } ∧
          Spec.post { selectedBlock := { position := 10 }, otherBlocks := [{ position := 15 }],
                      distance := 10 }
                    { selectedBlock := { position := 10 }, otherBlocks := [{ position := 15 }],
                      accepted := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { selectedBlock := x.selectedBlock,
    otherBlocks := x.otherBlocks,
    accepted := decide (∀ other ∈ x.otherBlocks, x.selectedBlock.position + 5 ≤ other.position ∨
    other.position + 5 ≤ x.selectedBlock.position) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
