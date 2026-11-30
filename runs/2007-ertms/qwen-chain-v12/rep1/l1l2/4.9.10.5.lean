import ContractForge
open ContractForge

-- 4.9.10.5: The driver shall be able to use the Reversing function without needing to re-confirm the train data.

-- L0 spec

structure Input where
  trainData : String
  reversing : Bool
  deriving DecidableEq, Repr

structure Output where
  trainData : String
  reversing : Bool
  success   : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.reversing = true
  post := fun i o => o.success = true ∧
                     o.trainData = i.trainData ∧
                     o.reversing = i.reversing

example : Spec.pre { trainData := "123456", reversing := true } ∧
          Spec.post { trainData := "123456", reversing := true }
                    { success := true, trainData := "123456", reversing := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { trainData := x.trainData,
    reversing := x.reversing,
    success := true }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
