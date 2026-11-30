import ContractForge
open ContractForge

-- 13.1.6: 13.1.6 The Train emergency call shall be sent to all drivers and controller(s) within an area, which is pre-defined to meet operational requirements. The predefined areas for emergency calls shall include, where necessary, parts of one or more network(s). (M)

-- L0 spec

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

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { driversNotified := decide (x.drivers.all (fun d => x.predefinedAreas.contains d.area)),
    controllersNotified := decide (x.controllers.all (fun c => x.predefinedAreas.contains c.area)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
