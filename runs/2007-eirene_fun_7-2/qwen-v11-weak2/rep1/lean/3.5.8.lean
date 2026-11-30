import ContractForge
open ContractForge

-- 3.5.8: 3.5.8 Requirement 3.5.7 needs further technical specification changes before field implementation can be achieved. (I)
-- compiles: True · rejects_bad_example: True · checked: True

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
