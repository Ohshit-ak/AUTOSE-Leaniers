import ContractForge
open ContractForge

-- 13.1.6: 13.1.6 The Train emergency call shall be sent to all drivers and controller(s) within an area, which is pre-defined to meet operational requirements. The predefined areas for emergency calls shall include, where necessary, parts of one or more network(s). (M)
-- compiles: True · rejects_bad_example: None · checked: False

structure Area where
  network : String
  part : String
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
  areas : List Area
  deriving DecidableEq, Repr

structure Output where
  drivers : List Driver
  controllers : List Controller
  deriving DecidableEq, Repr

def Spec : Contract Input Output where
  pre  := fun i => i.areas.Nodup
  post := fun i o =>
    ∀ d ∈ o.drivers, d.area ∈ i.areas ∧
    (∃ a ∈ i.areas, a.network = d.area.network ∧ a.part = d.area.part) ∧
    ∀ c ∈ o.controllers, c.area ∈ i.areas ∧
    (∃ a ∈ i.areas, a.network = c.area.network ∧ a.part = c.area.part)

example : Spec.pre { areas := [{ network := "network1", part := "partA" },
                               { network := "network2", part := "partB" }] } ∧
          Spec.post { areas := [{ network := "network1", part := "partA" },
                                 { network := "network2", part := "partB" }] }
                    { drivers := [{ id := 1, area := { network := "network1", part := "partA" } },
                                  { id := 2, area := { network := "network2", part := "partB" } }],
                      controllers := [{ id := 3, area := { network := "network1", part := "partA" } },
                                      { id := 4, area := { network := "network2", part := "partB" } }] } := by
  unfold Spec; decide
