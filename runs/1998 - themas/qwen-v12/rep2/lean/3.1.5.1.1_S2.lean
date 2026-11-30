import ContractForge
open ContractForge

-- 3.1.5.1.1/S2: The THEMAS system shall limit the number of heating or cooling units t hat may be running simultaneously.
-- compiles: True · rejects_bad_example: True · checked: True

structure Input where
  runningUnits : List Nat
  maxUnits     : Nat
  deriving DecidableEq, Repr

structure Output where
  runningUnits : List Nat
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.runningUnits.Nodup ∧ i.runningUnits.length ≤ i.maxUnits
  post := fun i o => o.runningUnits = i.runningUnits.filter (fun u => u < i.maxUnits)

example : Spec.pre { runningUnits := [1, 2, 3], maxUnits := 5 } ∧
          Spec.post { runningUnits := [1, 2, 3], maxUnits := 5 }
                    { runningUnits := [1, 2, 3] } := by
  unfold Spec; decide
