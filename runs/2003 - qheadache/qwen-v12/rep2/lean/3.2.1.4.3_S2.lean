import ContractForge
open ContractForge

-- 3.2.1.4.3/S2: The selected block can' mt ove near other blocks at least 0.05x from the others blocks.
-- compiles: False · rejects_bad_example: None · checked: False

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
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.distance ≥ 5
  post := fun i o => o.selectedBlock = i.selectedBlock ∧
                     o.otherBlocks = i.otherBlocks ∧
                     (o.selectedBlock.position - i.selectedBlock.position).abs ≥ i.distance ∧
                     ∀ b ∈ o.otherBlocks, (o.selectedBlock.position - b.position).abs ≥ i.distance

example : Spec.pre { selectedBlock := { position := 10 }, otherBlocks := [{ position := 5 }, { position := 15 }],
                     distance := 5 } ∧
          Spec.post { selectedBlock := { position := 10 }, otherBlocks := [{ position := 5 }, { position := 15 }],
                      distance := 5 }
                    { selectedBlock := { position := 10 }, otherBlocks := [{ position := 5 }, { position := 15 }] } := by
  unfold Spec; decide
