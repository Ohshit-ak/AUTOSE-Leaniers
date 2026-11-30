import ContractForge
open ContractForge

-- 5.2.3.30: 5.2.3.30 A means to override the currently registered train number shall be provided to the newly registering driver. (M)

-- L0 spec

structure TrainNumber where
  number : Nat
  deriving DecidableEq, Repr

structure Driver where
  id      : Nat
  trainNo : Option TrainNumber
  deriving DecidableEq, Repr

structure Input where
  currentDriver : Driver
  newDriver     : Driver
  override      : Bool
  deriving DecidableEq, Repr

structure Output where
  currentDriver : Driver
  newDriver     : Driver
  overriding    : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.override = true ∧ i.currentDriver.id = i.newDriver.id
  post := fun i o => o.currentDriver = i.currentDriver ∧
                     o.newDriver = { i.newDriver with trainNo := i.currentDriver.trainNo } ∧
                     o.overriding = true

example : Spec.pre { currentDriver := { id := 1, trainNo := some { number := 123 } },
                     newDriver := { id := 1, trainNo := none }, override := true } ∧
          Spec.post { currentDriver := { id := 1, trainNo := some { number := 123 } },
                      newDriver := { id := 1, trainNo := none }, override := true }
                    { currentDriver := { id := 1, trainNo := some { number := 123 } },
                      newDriver := { id := 1, trainNo := some { number := 123 } }, overriding := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { currentDriver := x.currentDriver,
    newDriver := { x.newDriver with trainNo := x.currentDriver.trainNo },
    overriding := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
