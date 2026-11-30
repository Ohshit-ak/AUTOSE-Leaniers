import ContractForge
open ContractForge

-- 13.1.6: 13.1.6 The Train emergency call shall be sent to all drivers and controller(s) within an area, which is pre-defined to meet operational requirements. The predefined areas for emergency calls shall include, where necessary, parts of one or more network(s). (M)

-- L0 spec

structure Area where
  network : String
  part    : String
  deriving DecidableEq, Repr

structure Input where
  predefinedAreas : List Area
  deriving DecidableEq, Repr

structure Output where
  driversNotified : Bool
  controllersNotified : Bool
  areaNotified : Area
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.predefinedAreas.Nodup
  post := fun i o =>
    (o.driversNotified = true ↔
      ∀ a ∈ i.predefinedAreas, a.network = o.areaNotified.network ∧ a.part = o.areaNotified.part) ∧
    (o.controllersNotified = true ↔
      ∀ a ∈ i.predefinedAreas, a.network = o.areaNotified.network ∧ a.part = o.areaNotified.part) ∧
    o.areaNotified ∈ i.predefinedAreas

example : Spec.pre { predefinedAreas := [{ network := "network1", part := "part1" }, { network := "network2", part := "part2" }] } ∧ Spec.post { predefinedAreas := [{ network := "network1", part := "part1" }, { network := "network2", part := "part2" }] } { driversNotified := false, controllersNotified := false, areaNotified := { network := "network1", part := "part1" } } := by
  unfold Spec; decide

-- L1 architecture (mode=single-fallback, success=True)

-- not split (the two-component split failed): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=False)

def SpecImpl (x : Input) : Output :=
  { driversNotified := true,
    controllersNotified := true,
    areaNotified := x.predefinedAreas.headD { network := "", part := "" }
  }
