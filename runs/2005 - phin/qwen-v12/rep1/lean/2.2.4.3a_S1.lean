import ContractForge
open ContractForge

-- 2.2.4.3a/S1: Exposure investigation data to be captured must include information related to exposure levels, type of exposure (e.g., intimate, social, household, common conveyance), place of exposure, length of time the entity was exposed, frequency of exposure, and the entity's proximity to the source of exposure.
-- compiles: True · rejects_bad_example: False · checked: False

structure Exposure where
  level        : String
  type         : String
  place        : String
  time         : Nat
  frequency    : Nat
  proximity    : String
  deriving DecidableEq, Repr

structure Input where
  exposure : Exposure
  deriving DecidableEq, Repr

structure Output where
  valid     : Bool
  message   : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.valid = true ↔
    (i.exposure.level ≠ "" ∧
     i.exposure.type ≠ "" ∧
     i.exposure.place ≠ "" ∧
     0 < i.exposure.time ∧
     0 < i.exposure.frequency ∧
     i.exposure.proximity ≠ "")

example : Spec.pre { exposure := { level := "high", type := "intimate", place := "home", time := 5, frequency := 2, proximity := "close" } } ∧
          Spec.post { exposure := { level := "high", type := "intimate", place := "home", time := 5, frequency := 2, proximity := "close" } }
                    { valid := true, message := "" } := by
  unfold Spec; decide
