import ContractForge
open ContractForge

-- 2.4/S4: When a signal is sent to a heating or cooling unit, no signal shall be available to allow the THEMAS system to determine if the signal sent to the unit was realized by the unit.
-- compiles: True · rejects_bad_example: None · checked: True

structure Signal where
  unit : String
  action : String
  deriving DecidableEq, Repr

structure Input where
  signal : Signal
  deriving DecidableEq, Repr

structure Output where
  signal : Signal
  result : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.signal.action ∈ ["heat", "cool"]
  post := fun i o => o.signal = i.signal ∧
                     o.result = "The signal was sent but not confirmed by the unit"

example : Spec.pre { signal := { unit := "kitchen", action := "heat" } } ∧
          Spec.post { signal := { unit := "kitchen", action := "heat" } }
                    { signal := { unit := "kitchen", action := "heat" }, result := "The signal was sent but not confirmed by the unit" } := by
  unfold Spec; decide
