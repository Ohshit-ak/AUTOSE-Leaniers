import ContractForge
open ContractForge

-- 4.2.3.6b: The train shall, as a minimum, be supervised to a ceiling speed; the supervised speed shall not be shown on the DMI unless selected by the driver.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  ceilingSpeed : Nat
  showSupervisedSpeed : Bool
  deriving DecidableEq, Repr

structure Output where
  supervisedSpeed : Nat
  showing        : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.ceilingSpeed
  post := fun i o => (o.supervisedSpeed ≤ i.ceilingSpeed) ∧
                     (o.showing = true ↔ i.showSupervisedSpeed) ∧
                     (o.showing = false → o.supervisedSpeed = 0)

example : Spec.pre { ceilingSpeed := 60, showSupervisedSpeed := false } ∧ Spec.post { ceilingSpeed := 60, showSupervisedSpeed := false } { supervisedSpeed := 0, showing := false } := by
  unfold Spec; decide
