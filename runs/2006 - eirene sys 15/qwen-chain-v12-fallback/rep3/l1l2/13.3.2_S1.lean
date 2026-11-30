import ContractForge
open ContractForge

-- 13.3.2/S1: The call area and list of train controllers for each emergency group call will be fixed in the Group Call Register (GCR) of the anchor MSC.

-- L0 spec

structure CallArea where
  id : Nat
  name : String
  Nodup : Bool := true
  deriving DecidableEq, Repr

structure TrainController where
  id : Nat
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
  pre  := fun i => i.gcr.all (fun g => g.callArea.Nodup ∧ g.trainControllers.Nodup)
  post := fun i o => o.gcr = i.gcr

example : Spec.pre { gcr := [{ callArea := { id := 1, name := "Area1" },
                               trainControllers := [{ id := 2, name := "TC1" },
                                                    { id := 3, name := "TC2" }] },
                             { callArea := { id := 4, name := "Area2" },
                               trainControllers := [{ id := 5, name := "TC3" }] }] } ∧
          Spec.post { gcr := [{ callArea := { id := 1, name := "Area1" },
                                trainControllers := [{ id := 2, name := "TC1" },
                                                     { id := 3, name := "TC2" }] },
                               { callArea := { id := 4, name := "Area2" },
                                 trainControllers := [{ id := 5, name := "TC3" }] }] }
                    { gcr := [{ callArea := { id := 1, name := "Area1" },
                                trainControllers := [{ id := 2, name := "TC1" },
                                                     { id := 3, name := "TC2" }] },
                              { callArea := { id := 4, name := "Area2" },
                                trainControllers := [{ id := 5, name := "TC3" }] }] } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (`post` is a single condition): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { gcr := x.gcr }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
