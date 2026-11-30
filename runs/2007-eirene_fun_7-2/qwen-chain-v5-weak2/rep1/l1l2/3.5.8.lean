import ContractForge
open ContractForge

-- 3.5.8: 3.5.8 Requirement 3.5.7 needs further technical specification changes before field implementation can be achieved. (I)

-- L0 spec

structure Device where
  name : String
  active : Bool
  deriving DecidableEq, Repr

structure Area where
  name : String
  devices : List Device
  deriving DecidableEq, Repr

structure Input where
  areas : List Area
  deriving DecidableEq, Repr

structure Output where
  broadcast : Bool
  groupCall : Bool
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.areas.Nodup
  post := fun i o => (o.broadcast = true ↔
    ∃ a ∈ i.areas, a.devices.any (fun d => d.active = true)) ∧
    (o.groupCall = true ↔
    ∃ a ∈ i.areas, a.devices.any (fun d => d.active = true))

example : Spec.pre { areas := [{ name := "Area1", devices := [{ name := "Dev1", active := true }, { name := "Dev2", active := false }] },
                               { name := "Area2", devices := [{ name := "Dev3", active := false }, { name := "Dev4", active := true }] }] } ∧
          Spec.post { areas := [{ name := "Area1", devices := [{ name := "Dev1", active := true }, { name := "Dev2", active := false }] },
                                 { name := "Area2", devices := [{ name := "Dev3", active := false }, { name := "Dev4", active := true }] }] }
                    { broadcast := true, groupCall := true } := by
  unfold Spec; decide

-- L1 architecture (mode=single, success=True)

-- not split (no intermediate result (no output field of `post` is stated in terms of another)): the one component is `Spec` itself
theorem po2 : Contract.Refines Spec Spec :=
  ⟨fun _ h => h, fun _ _ _ h => h⟩

-- L2 Spec (success=True)

def SpecImpl (x : Input) : Output :=
  { broadcast := decide (∃ a ∈ x.areas, a.devices.any (fun d => d.active = true)),
    groupCall := decide (∃ a ∈ x.areas, a.devices.any (fun d => d.active = true)) }

theorem SpecImpl_ok : Spec.Satisfies SpecImpl := by
  discharge_po3 [Spec, SpecImpl]

-- end to end (checked=True)

theorem system_ok : Spec.Satisfies SpecImpl :=
  Contract.refines_sound po2 SpecImpl_ok
