import ContractForge
open ContractForge

-- 13.3.2/S1: The call area and list of train controllers for each emergency group call will be fixed in the Group Call Register (GCR) of the anchor MSC.
-- compiles: True · rejects_bad_example: True · checked: True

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
