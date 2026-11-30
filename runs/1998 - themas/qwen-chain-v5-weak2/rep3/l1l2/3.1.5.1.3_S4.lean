import ContractForge
open ContractForge

-- 3.1.5.1.3/S4: If the maximum number of heating or cooling units is already running, the request will be added to a LIFO queue.

-- L0 spec

structure Input where
  maxUnits : Nat
  runningUnits : Nat
  request : Bool
  deriving DecidableEq, Repr

structure Output where
  maxUnits : Nat
  runningUnits : Nat
  inQueue : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.runningUnits ≤ i.maxUnits
  post := fun i o => (o.runningUnits = i.runningUnits ∧ o.inQueue = true ↔
                      i.request = true ∧ i.runningUnits = i.maxUnits) ∧
                     (o.runningUnits = i.runningUnits + 1 ∧ o.inQueue = false ↔
                      i.request = true ∧ i.runningUnits < i.maxUnits)

example : Spec.pre { maxUnits := 5, runningUnits := 5, request := true } ∧
          ¬ Spec.post { maxUnits := 5, runningUnits := 5, request := true }
                       { maxUnits := 5, runningUnits := 6, inQueue := false } := by
  unfold Spec; decide

-- L1 architecture (mode=chain, success=False)

structure Mid where
  runningUnits : Nat
  inQueue : Bool
  maxUnits : Nat
  deriving DecidableEq, Repr

def ComputeRunningUnitsContract : Contract Input Mid where
  pre  := fun i => i.runningUnits ≤ i.maxUnits
  post := fun i m => (m.runningUnits = i.runningUnits ∧ m.inQueue = true ↔ i.request = true ∧ i.runningUnits = i.maxUnits) ∧ m.maxUnits = i.maxUnits

def UpdateRunningUnitsContract : Contract Mid Output where
  pre  := fun _ => True
  post := fun m o => (o.runningUnits = m.runningUnits + 1 ∧ o.inQueue = false ↔
                      m.inQueue = true ∧ m.runningUnits < m.maxUnits) ∧
                     (o.runningUnits = m.runningUnits ∧ o.inQueue = true ↔
                      m.inQueue = true ∧ m.runningUnits = m.maxUnits)


