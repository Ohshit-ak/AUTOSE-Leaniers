import ContractForge
open ContractForge

-- 5.2.3.26: 5.2.3.26 It shall be possible for the driver to register and deregister a train number in the following ways: 1) enter train number; (M) 2) initiate automated request (applicable only for leading driver). (O)

-- L0 spec

structure TrainNumber where
  number : String
  deriving DecidableEq, Repr

structure Input where
  driverType : String
  trainNumber : Option TrainNumber
  deriving DecidableEq, Repr

structure Output where
  registered : Bool
  trainNumber : Option TrainNumber
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.driverType = "leading" ∨ i.trainNumber = none
  post := fun i o => (o.registered = true ↔ i.trainNumber ≠ none) ∧
                     (o.registered = false → o.trainNumber = i.trainNumber) ∧
                     (o.registered = true → o.trainNumber = i.trainNumber)

example : Spec.pre { driverType := "leading", trainNumber := none } ∧ Spec.post { driverType := "leading", trainNumber := none } { registered := false, trainNumber := none } := by
  unfold Spec; decide

-- L1 architecture (mode=single-not-decomposable, success=True)

-- not split (not decomposable (every split was an identity)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { registered := decide (x.trainNumber ≠ none),
    trainNumber := if x.trainNumber ≠ none then x.trainNumber else none }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
