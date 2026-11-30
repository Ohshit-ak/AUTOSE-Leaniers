import ContractForge
open ContractForge

-- 4.2.4.1/I6: Logging System logging information should include all important events, properly timestamped and indexed. The goal is to be able to recreate the steps in a observation from the system logs.

-- L0 spec

structure LogEntry where
  event : String
  timestamp : Nat
  index : Nat
  deriving DecidableEq, Repr

structure Input where
  logs : List LogEntry
  deriving DecidableEq, Repr

structure Output where
  steps : List LogEntry
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.logs.Nodup
  post := fun i o => o.steps.length = i.logs.length ∧
                     (∀ j ∈ i.logs, ∃ k ∈ o.steps, j.event = k.event ∧ j.timestamp = k.timestamp ∧ j.index = k.index)

example : Spec.pre { logs := [{ event := "Login", timestamp := 1, index := 0 },
                               { event := "Action", timestamp := 2, index := 1 },
                               { event := "Logout", timestamp := 3, index := 2 }] } ∧
          Spec.post { logs := [{ event := "Login", timestamp := 1, index := 0 },
                                { event := "Action", timestamp := 2, index := 1 },
                                { event := "Logout", timestamp := 3, index := 2 }] }
                    { steps := [{ event := "Login", timestamp := 1, index := 0 },
                                { event := "Action", timestamp := 2, index := 1 },
                                { event := "Logout", timestamp := 3, index := 2 }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { steps := x.logs }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
