import ContractForge
open ContractForge

-- 4.2.3.6b: The train shall, as a minimum, be supervised to a ceiling speed; the supervised speed shall not be shown on the DMI unless selected by the driver.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  ceilingSpeed : Nat
  deriving DecidableEq, Repr

structure Output where
  supervisedSpeed : Nat
  showingOnDMI   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.ceilingSpeed
  post := fun i o => (o.supervisedSpeed ≤ i.ceilingSpeed) ∧
                     (o.showingOnDMI = false → o.supervisedSpeed = i.ceilingSpeed) ∧
                     (o.showingOnDMI = true → o.supervisedSpeed = i.ceilingSpeed ∧ ¬ o.showingOnDMI)

example : Spec.pre { ceilingSpeed := 60 } ∧
          Spec.post { ceilingSpeed := 60 }
                    { supervisedSpeed := 60, showingOnDMI := false } := by
  unfold Spec; decide
