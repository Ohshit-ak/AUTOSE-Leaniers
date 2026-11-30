import ContractForge
open ContractForge

-- 5.2.1.2c: In ETCS with RBC this restriction on performance shall, if possible be transmitted to the RBC.

-- L0 spec

structure Input where
  rbcConnection : Bool
  equipmentFailure : Bool
  performanceRestriction : String
  deriving DecidableEq, Repr

structure Output where
  rbcReceived : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.rbcConnection = true ∧ i.equipmentFailure = true
  post := fun i o => (o.rbcReceived = true ↔ i.rbcConnection = true ∧
                      i.equipmentFailure = true ∧ i.performanceRestriction ≠ "") ∧
                     (o.rbcReceived = false → o.rbcReceived = i.rbcConnection)

example : Spec.pre { rbcConnection := true, equipmentFailure := true,
                     performanceRestriction := "speed limit" } ∧
          Spec.post { rbcConnection := true, equipmentFailure := true,
                      performanceRestriction := "speed limit" }
                    { rbcReceived := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { rbcReceived := decide (x.rbcConnection = true ∧
                      x.equipmentFailure = true ∧ x.performanceRestriction ≠ "") }
