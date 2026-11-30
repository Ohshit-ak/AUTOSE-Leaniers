import ContractForge
open ContractForge

-- 4.1.2.10: Current train data shall be stored (except at transition to shunting) in the ETCS equipment until the traction unit is not operative.

-- L0 spec

structure TrainData where
  current : String
  deriving DecidableEq, Repr

structure Input where
  tractionUnitOperative : Bool
  deriving DecidableEq, Repr

structure Output where
  currentTrainData : Option TrainData
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => true
  post := fun i o => (o.currentTrainData = some { current := "current train data" } ↔
    i.tractionUnitOperative) ∧
                     (o.currentTrainData = none ↔ ¬i.tractionUnitOperative)

example : Spec.pre { tractionUnitOperative := true } ∧
          Spec.post { tractionUnitOperative := true }
                    { currentTrainData := some { current := "current train data" } } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { currentTrainData := if x.tractionUnitOperative then some { current := "current train data" } else none }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
