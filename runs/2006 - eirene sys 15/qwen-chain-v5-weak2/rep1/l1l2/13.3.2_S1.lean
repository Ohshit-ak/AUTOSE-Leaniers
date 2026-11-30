import ContractForge
open ContractForge

-- 13.3.2/S1: The call area and list of train controllers for each emergency group call will be fixed in the Group Call Register (GCR) of the anchor MSC.

-- L0 spec

structure CallArea where
  name : String
  Nodup : Bool := true
  deriving DecidableEq, Repr

structure TrainController where
  name : String
  deriving DecidableEq, Repr

structure EmergencyGroup where
  callArea : CallArea
  trainControllers : List TrainController
  Nodup : Bool := true
  deriving DecidableEq, Repr

structure Input where
  gcr : List EmergencyGroup
  deriving DecidableEq, Repr

structure Output where
  gcr : List EmergencyGroup
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.gcr.Nodup
  post := fun i o => o.gcr = i.gcr.filter (fun g => g.callArea.Nodup ∧ g.trainControllers.Nodup) ∧
                     ∀ g ∈ o.gcr, g.callArea.Nodup ∧ g.trainControllers.Nodup

example : Spec.pre { gcr := [{ callArea := { name := "Area1" },
                               trainControllers := [{ name := "TC1" }] },
                             { callArea := { name := "Area2" },
                               trainControllers := [{ name := "TC2" }] }] } ∧
          Spec.post { gcr := [{ callArea := { name := "Area1" },
                                trainControllers := [{ name := "TC1" }] },
                               { callArea := { name := "Area2" },
                                 trainControllers := [{ name := "TC2" }] }] }
                    { gcr := [{ callArea := { name := "Area1" },
                                trainControllers := [{ name := "TC1" }] },
                              { callArea := { name := "Area2" },
                                trainControllers := [{ name := "TC2" }] }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { gcr := x.gcr.filter (fun g => g.callArea.Nodup ∧ g.trainControllers.Nodup) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
