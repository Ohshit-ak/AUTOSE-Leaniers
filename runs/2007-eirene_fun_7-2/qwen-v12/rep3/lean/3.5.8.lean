import ContractForge
open ContractForge

-- 3.5.8: 3.5.8 Requirement 3.5.7 needs further technical specification changes before field implementation can be achieved. (I)
-- compiles: True · rejects_bad_example: True · checked: True

structure Area where
  id : Nat
  deriving DecidableEq, Repr

structure Input where
  areas : List Area
  targetAreas : List Area
  deriving DecidableEq, Repr

structure Output where
  canHandle : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.areas.Nodup
  post := fun i o => o.canHandle ↔
    (i.targetAreas.length = 0 → true) ∧
    (i.targetAreas.length > 0 →
      i.targetAreas.all (fun a => a ∈ i.areas) ∧
      i.targetAreas.Nodup)

example : Spec.pre { areas := [{ id := 1 }, { id := 2 }], targetAreas := [] } ∧
          Spec.post { areas := [{ id := 1 }, { id := 2 }], targetAreas := [] }
                    { canHandle := true } := by
  unfold Spec; decide

example : Spec.pre { areas := [{ id := 1 }, { id := 2 }], targetAreas := [{ id := 1 }, { id := 3 }] } ∧
          Spec.post { areas := [{ id := 1 }, { id := 2 }], targetAreas := [{ id := 1 }, { id := 3 }] }
                    { canHandle := false } := by
  unfold Spec; decide
