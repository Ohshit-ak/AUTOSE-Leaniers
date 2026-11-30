import ContractForge
open ContractForge

-- 3.2.5/S6: Operations staff have privileges to change the environment, meaning selecting a suitable combination of instrumentsThe operational software should know which subsystems are installed and operational at any given time.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  subsystems : List String
  deriving DecidableEq, Repr

structure Output where
  selected : List String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.subsystems.Nodup
  post := fun i o => o.selected ⊆ i.subsystems ∧
                     (o.selected.length > 0 ↔
                      ∃ s ∈ i.subsystems, s ≠ "" ∧
                      (∀ s' ∈ i.subsystems, s' ≠ "" → s' ≠ s)) ∧
                     (o.selected = [] ↔
                      i.subsystems = [])

example : Spec.pre { subsystems := [] } ∧ Spec.post { subsystems := [] } { selected := [] } := by
  unfold Spec; decide
