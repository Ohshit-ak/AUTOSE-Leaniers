import ContractForge
open ContractForge

-- 13.3.2/S1: The call area and list of train controllers for each emergency group call will be fixed in the Group Call Register (GCR) of the anchor MSC.
-- compiles: False · rejects_bad_example: None · checked: False

structure CallArea where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure TrainController where
  id : Nat
  name : String
  deriving DecidableEq, Repr

structure EmergencyGroup where
  id : Nat
  name : String
  callArea : CallArea
  trainControllers : List TrainController
  deriving DecidableEq, Repr

structure Input where
  gcr : List EmergencyGroup
  deriving DecidableEq, Repr

structure Output where
  gcr : List EmergencyGroup
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.gcr.Nodup
  post := fun i o => o.gcr = i.gcr ∧
                     ∀ g ∈ o.gcr, g.callArea ∈ i.gcr.map (·.callArea) ∧
                     g.trainControllers.Nodup ∧
                     ∀ tc ∈ g.trainControllers, tc ∈ i.gcr.map (·.trainControllers).flatten

example : Spec.pre { gcr := [{ id := 1, name := "Group1", callArea := { id := 1, name := "Area1" },
                                trainControllers := [{ id := 1, name := "TC1" }, { id := 2, name := "TC2" }] },
                              { id := 2, name := "Group2", callArea := { id := 2, name := "Area2" },
                                trainControllers := [{ id := 3, name := "TC3" }] }] } ∧
          Spec.post { gcr := [{ id := 1, name := "Group1", callArea := { id := 1, name := "Area1" },
                                trainControllers := [{ id := 1, name := "TC1" }, { id := 2, name := "TC2" }] },
                              { id := 2, name := "Group2", callArea := { id := 2, name := "Area2" },
                                trainControllers := [{ id := 3, name := "TC3" }] }] }
                    { gcr := [{ id := 1, name := "Group1", callArea := { id := 1, name := "Area1" },
                                trainControllers := [{ id := 1, name := "TC1" }, { id := 2, name := "TC2" }] },
                              { id := 2, name := "Group2", callArea := { id := 2, name := "Area2" },
                                trainControllers := [{ id := 3, name := "TC3" }] }] } := by
  unfold Spec; decide
