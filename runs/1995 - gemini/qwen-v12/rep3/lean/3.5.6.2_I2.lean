import ContractForge
open ContractForge

-- 3.5.6.2/I2: soft limit switches - the software will detect unsafe areas and halt; the software will allow movement off of soft limits
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  position : Nat
  softLimit : Nat
  haltAtSoftLimit : Bool
  deriving DecidableEq, Repr

structure Output where
  halted : Bool
  moved : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.softLimit ∧ i.position < i.softLimit ∧ i.haltAtSoftLimit
  post := fun i o => (o.halted = true ↔ i.position = i.softLimit - 1) ∧
                     (o.moved = true ↔ i.position < i.softLimit - 1 ∧ ¬i.haltAtSoftLimit)

example : Spec.pre { position := 5, softLimit := 10, haltAtSoftLimit := true } ∧ Spec.post { position := 5, softLimit := 10, haltAtSoftLimit := true } { halted := false, moved := false } := by
  unfold Spec; decide
