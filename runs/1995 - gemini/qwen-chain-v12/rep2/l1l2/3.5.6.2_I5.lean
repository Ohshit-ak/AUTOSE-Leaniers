import ContractForge
open ContractForge

-- 3.5.6.2/I5: hard limit switches - these switches will remove power from actuator when beyond soft limits; the software/electrical systems will allow movement off of hard limits

-- L0 spec

structure ActuatorState where
  position : Nat
  deriving DecidableEq, Repr

structure Input where
  softLimits : Nat
  hardLimits : Nat
  position   : Nat
  deriving DecidableEq, Repr

structure Output where
  powerOn   : Bool
  movementAllowed : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => 0 < i.softLimits ∧ 0 < i.hardLimits ∧ i.softLimits < i.hardLimits
  post := fun i o => (o.powerOn = true ↔ i.position ≤ i.softLimits) ∧
                     (o.powerOn = false ↔ i.position > i.hardLimits) ∧
                     (o.movementAllowed = true ↔ i.position ≤ i.hardLimits)

example : Spec.pre { softLimits := 50, hardLimits := 100, position := 40 } ∧
          Spec.post { softLimits := 50, hardLimits := 100, position := 40 }
                    { powerOn := true, movementAllowed := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { powerOn := decide (x.position ≤ x.softLimits),
    movementAllowed := decide (x.position ≤ x.hardLimits) }
