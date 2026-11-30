import ContractForge
open ContractForge

-- 4.2.3.6b: The train shall, as a minimum, be supervised to a ceiling speed; the supervised speed shall not be shown on the DMI unless selected by the driver.

-- L0 spec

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

-- L1 architecture (mode=chain, success=False)

structure Mid where
  supervisedSpeed : Nat
  showingOnDMI    : Bool
  deriving DecidableEq, Repr

def ComputeSupervisedSpeedContract : Contract Input Mid where
  pre  := fun i => 0 < i.ceilingSpeed
  post := fun i m => m.supervisedSpeed ≤ i.ceilingSpeed ∧
                     (m.supervisedSpeed = i.ceilingSpeed → ¬ m.showingOnDMI)

def ApplyShowOnDMICheckContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.supervisedSpeed = m.supervisedSpeed) ∧
                     (o.showingOnDMI = false → o.supervisedSpeed = m.supervisedSpeed) ∧
                     (o.showingOnDMI = true → o.supervisedSpeed = m.supervisedSpeed ∧ ¬ o.showingOnDMI)
