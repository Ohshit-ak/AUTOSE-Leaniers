import ContractForge
open ContractForge

-- 4.4.1.2: Information received shall not influence the traction unit(s) with in-operative cabs.
-- compiles: True · rejects_bad_example: True · checked: True

structure TractionUnit where
  cabStatus : Bool -- true if the cab is in-operative, false otherwise
  powerLevel : Nat -- power level of the traction unit
  deriving DecidableEq, Repr

structure Input where
  cabStatuses : List Bool
  powerLevels : List Nat
  deriving DecidableEq, Repr

structure Output where
  cabStatuses : List Bool
  powerLevels : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.cabStatuses.Nodup ∧ i.powerLevels.Nodup
  post := fun i o => (o.cabStatuses = i.cabStatuses ∧ o.powerLevels = i.powerLevels) ∧
                     (o.cabStatuses.all (fun c => c ∨ (i.powerLevels.length = o.powerLevels.length)))

example : Spec.pre { cabStatuses := [true, false], powerLevels := [50, 75] } ∧
          Spec.post { cabStatuses := [true, false], powerLevels := [50, 75] }
                     { cabStatuses := [true, false], powerLevels := [50, 75] } := by
  unfold Spec; decide
