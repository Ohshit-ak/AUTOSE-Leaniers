import ContractForge
open ContractForge

-- 3.5.8: 3.5.8 Requirement 3.5.7 needs further technical specification changes before field implementation can be achieved. (I)
-- compiles: True · rejects_bad_example: True · checked: True

structure Area where
  id : Nat
  type : String
  deriving DecidableEq, Repr

structure Input where
  areas : List Area
  deriving DecidableEq, Repr

structure Output where
  broadcast : Area
  groupCall : List Area
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.areas.Nodup
  post := fun i o =>
    (o.broadcast ∈ i.areas ∧ o.broadcast.type = "broadcast") ∧
    (o.groupCall.all (fun a => a ∈ i.areas ∧ a.type = "groupCall") ∧
     o.groupCall.Nodup) ∧
    (o.broadcast = o.groupCall.headD o.broadcast)

example : Spec.pre { areas := [{ id := 1, type := "broadcast" }, { id := 2, type := "groupCall" }] } ∧ Spec.post { areas := [{ id := 1, type := "broadcast" }, { id := 2, type := "groupCall" }] } { broadcast := { id := 1, type := "broadcast" }, groupCall := [] } := by
  unfold Spec; decide
