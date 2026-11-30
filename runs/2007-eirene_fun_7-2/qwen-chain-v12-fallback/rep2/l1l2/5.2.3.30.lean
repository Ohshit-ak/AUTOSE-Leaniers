import ContractForge
open ContractForge

-- 5.2.3.30: 5.2.3.30 A means to override the currently registered train number shall be provided to the newly registering driver. (M)

-- L0 spec

structure TrainNumber where
  number : Nat
  deriving DecidableEq, Repr

structure Driver where
  registeredNumber : Option TrainNumber
  deriving DecidableEq, Repr

structure Input where
  registeredDriver : Driver
  newDriver        : Driver
  override         : Bool
  deriving DecidableEq, Repr

structure Output where
  registeredDriver : Driver
  newDriver        : Driver
  overriding       : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.override = true
  post := fun i o => o.registeredDriver = i.registeredDriver ∧
                     (o.newDriver.registeredNumber = none ↔ i.newDriver.registeredNumber ≠ none) ∧
                     o.overriding = true

example : Spec.pre { registeredDriver := { registeredNumber := none },
                     newDriver := { registeredNumber := some { number := 12345 } },
                     override := true } ∧
          Spec.post { registeredDriver := { registeredNumber := none },
                      newDriver := { registeredNumber := some { number := 12345 } },
                      override := true }
                    { registeredDriver := { registeredNumber := none },
                      newDriver := { registeredNumber := none },
                      overriding := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { registeredDriver := x.registeredDriver,
    newDriver := { registeredNumber := none },
    overriding := true }
