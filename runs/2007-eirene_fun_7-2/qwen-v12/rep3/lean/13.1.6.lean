import ContractForge
open ContractForge

-- 13.1.6: 13.1.6 The Train emergency call shall be sent to all drivers and controller(s) within an area, which is pre-defined to meet operational requirements. The predefined areas for emergency calls shall include, where necessary, parts of one or more network(s). (M)
-- compiles: True · rejects_bad_example: True · checked: True

structure Area where
  name : String
  deriving DecidableEq, Repr

structure Driver where
  id : Nat
  area : Area
  deriving DecidableEq, Repr

structure Controller where
  id : Nat
  area : Area
  deriving DecidableEq, Repr

structure Input where
  emergencyCall : Bool
  predefinedAreas : List Area
  drivers : List Driver
  controllers : List Controller
  deriving DecidableEq, Repr

structure Output where
  driversNotified : Bool
  controllersNotified : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.emergencyCall = true
  post := fun i o =>
    (o.driversNotified = true ↔ i.drivers.all (fun d => i.predefinedAreas.contains d.area)) ∧
    (o.controllersNotified = true ↔ i.controllers.all (fun c => i.predefinedAreas.contains c.area))

example : Spec.pre { emergencyCall := true, predefinedAreas := [{ name := "Area1" }],
                     drivers := [{ id := 1, area := { name := "Area1" } }],
                     controllers := [{ id := 2, area := { name := "Area1" } }] } ∧
          Spec.post { emergencyCall := true, predefinedAreas := [{ name := "Area1" }],
                      drivers := [{ id := 1, area := { name := "Area1" } }],
                      controllers := [{ id := 2, area := { name := "Area1" } }] }
                    { driversNotified := true, controllersNotified := true } := by
  unfold Spec; decide
