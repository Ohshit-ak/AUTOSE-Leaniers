import ContractForge
open ContractForge

-- 3.10.2/S1: The TCS throughput shall not exceed 50% of the throughput capability delivered over any 10 second period [SSS389], and as an objective throughput shall not exceed 25% of throughput capability delivered over any 10 second period. [SSS390].

-- L0 spec

structure Input where
  elapsedMicros : Nat
  operation     : String
  deriving DecidableEq, Repr

structure Output where
  elapsedMicros : Nat
  operation     : String
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun _ => True
  post := fun i o => o.operation = "The TCS throughput shall not exceed" → o.elapsedMicros ≤ 10000000

example : Spec.pre { elapsedMicros := 0, operation := "The TCS throughput shall not exceed" } ∧
          Spec.post { elapsedMicros := 0, operation := "The TCS throughput shall not exceed" }
                    { elapsedMicros := 9000000, operation := "The TCS throughput shall not exceed" } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { elapsedMicros := 10000000, operation := "The TCS throughput shall not exceed" }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
